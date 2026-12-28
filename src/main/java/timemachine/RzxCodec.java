package timemachine;

import snapshots.SnapshotException;
import snapshots.SnapshotFactory;
import snapshots.SnapshotSZX;
import snapshots.SpectrumState;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.zip.CRC32;
import java.util.zip.InflaterInputStream;

/** Reads and writes the unencrypted RZX 0.12/0.13 recording format. */
public final class RzxCodec {

    private static final int MAX_FILE_BYTES = 256 * 1024 * 1024;
    private static final int MAX_DECOMPRESSED_BYTES = 256 * 1024 * 1024;
    private static final int MAX_RZX_FRAMES = 2_000_000;
    private static final int RZX_HEADER_SIZE = 10;
    private static final int BLOCK_HEADER_SIZE = 5;
    private static final int BLOCK_CREATOR = 0x10;
    private static final int BLOCK_SECURITY_INFO = 0x20;
    private static final int BLOCK_SECURITY_SIGNATURE = 0x21;
    private static final int BLOCK_SNAPSHOT = 0x30;
    private static final int BLOCK_INPUT = 0x80;
    private static final int FLAG_EXTERNAL = 0x01;
    private static final int FLAG_COMPRESSED = 0x02;
    private static final int FLAG_PROTECTED = 0x01;
    private static final int REPEATED_INPUTS = 0xffff;

    private RzxCodec() {
    }

    /** Parses a local RZX file, rejecting truncated blocks, protected input and decompression bombs. */
    public static RzxRecording read(File file) throws SnapshotException {
        Objects.requireNonNull(file, "file");
        try {
            long fileSize = Files.size(file.toPath());
            if (fileSize < RZX_HEADER_SIZE || fileSize > MAX_FILE_BYTES) {
                throw invalid("RZX file has an invalid or unsupported size");
            }
            byte[] data = Files.readAllBytes(file.toPath());
            Cursor cursor = new Cursor(data);
            if (cursor.readU8() != 'R' || cursor.readU8() != 'Z'
                    || cursor.readU8() != 'X' || cursor.readU8() != '!') {
                throw invalid("Invalid RZX signature");
            }
            int major = cursor.readU8();
            int minor = cursor.readU8();
            cursor.readU32(); // global flags; signatures are not authenticated by this reader
            if (major != 0 || minor > 13) {
                throw invalid(String.format(Locale.ROOT,
                        "Unsupported RZX version %d.%02d (supported through 0.13)", major, minor));
            }

            SpectrumState pendingSnapshot = null;
            boolean creatorBlockFound = false;
            boolean inputBlockFound = false;
            long totalFrameCount = 0;
            byte[] previousInputs = null;
            List<RzxSegment> segments = new ArrayList<>();
            while (cursor.remaining() > 0) {
                if (cursor.remaining() < BLOCK_HEADER_SIZE) {
                    throw invalid("Truncated RZX block header");
                }
                int blockStart = cursor.position();
                int blockId = cursor.readU8();
                long blockLength = cursor.readU32();
                if (blockLength < BLOCK_HEADER_SIZE || blockLength > cursor.remaining() + BLOCK_HEADER_SIZE) {
                    throw invalid("RZX block length exceeds the available file data");
                }
                int payloadLength = Math.toIntExact(blockLength - BLOCK_HEADER_SIZE);
                byte[] payload = cursor.readBytes(payloadLength);
                Cursor block = new Cursor(payload);

                if (blockId == BLOCK_CREATOR) {
                    if (block.remaining() < 24) {
                        throw invalid("RZX creator block is truncated");
                    }
                    byte[] creator = block.readBytes(20);
                    if (Arrays.stream(toUnsignedInts(creator)).allMatch(value -> value == 0)) {
                        throw invalid("RZX creator name cannot be empty");
                    }
                    block.readU16();
                    block.readU16();
                    block.readBytes(block.remaining());
                    creatorBlockFound = true;
                } else if (blockId == BLOCK_SNAPSHOT) {
                    pendingSnapshot = readSnapshot(file.toPath(), block);
                } else if (blockId == BLOCK_INPUT) {
                    InputBlock inputBlock = readInput(block, previousInputs);
                    previousInputs = inputBlock.lastInputs();
                    inputBlockFound = true;
                    totalFrameCount += inputBlock.frames().size();
                    if (totalFrameCount > MAX_RZX_FRAMES) {
                        throw invalid("RZX recording exceeds the supported frame-count limit");
                    }
                    if (!inputBlock.frames().isEmpty()) {
                        segments.add(new RzxSegment(pendingSnapshot, inputBlock.tstatesAtStart(),
                                inputBlock.frames()));
                        pendingSnapshot = null;
                    }
                } else if (blockId == BLOCK_SECURITY_INFO || blockId == BLOCK_SECURITY_SIGNATURE) {
                    // Creator and security metadata do not affect replay. Protected input is rejected
                    // explicitly in the input block rather than interpreting encrypted bytes.
                }
                if (cursor.position() != blockStart + blockLength) {
                    throw invalid("RZX block parser did not consume the declared block length");
                }
            }
            if (!creatorBlockFound) {
                throw invalid("RZX file contains no creator information block");
            }
            if (!inputBlockFound) {
                throw invalid("RZX file contains no input recording block");
            }
            if (segments.isEmpty()) {
                throw invalid("RZX file contains no input frames");
            }
            return new RzxRecording(segments);
        } catch (SnapshotException e) {
            throw e;
        } catch (ArithmeticException | IOException | IllegalArgumentException e) {
            throw new SnapshotException("RZX file is malformed or cannot be read", e);
        }
    }

    /** Writes a portable RZX 0.13 file with an SZX starting snapshot and uncompressed input block. */
    public static void write(File file, SpectrumState state, long tstatesAtStart,
                             List<RzxFrame> frames) throws SnapshotException {
        Objects.requireNonNull(file, "file");
        Objects.requireNonNull(state, "state");
        frames = List.copyOf(Objects.requireNonNull(frames, "frames"));
        if (frames.isEmpty()) {
            throw new SnapshotException("An RZX recording must contain at least one frame");
        }
        if (frames.size() > MAX_RZX_FRAMES) {
            throw new SnapshotException("RZX recording exceeds the supported frame-count limit");
        }
        if (tstatesAtStart < 0 || tstatesAtStart > 0xffff_ffffL) {
            throw new SnapshotException("RZX T-state counter must fit in an unsigned DWORD");
        }
        Path temporarySnapshot = null;
        try {
            temporarySnapshot = Files.createTempFile("jspeccy-rzx-", ".szx");
            if (!new SnapshotSZX().save(temporarySnapshot.toFile(), state)) {
                throw new SnapshotException("Could not serialize the RZX starting snapshot");
            }
            byte[] snapshot = Files.readAllBytes(temporarySnapshot);

            ByteArrayOutputStream output = new ByteArrayOutputStream();
            output.write(new byte[]{'R', 'Z', 'X', '!', 0, 13, 0, 0, 0, 0});
            writeCreatorBlock(output);
            writeSnapshotBlock(output, snapshot);
            writeInputBlock(output, tstatesAtStart, frames);
            Files.write(file.toPath(), output.toByteArray());
        } catch (IOException | IllegalArgumentException e) {
            throw new SnapshotException("Could not write RZX recording", e);
        } finally {
            if (temporarySnapshot != null) {
                try {
                    Files.deleteIfExists(temporarySnapshot);
                } catch (IOException ignored) {
                    // Temporary snapshot cleanup must not hide the RZX write result.
                }
            }
        }
    }

    private static SpectrumState readSnapshot(Path rzxPath, Cursor block) throws SnapshotException {
        if (block.remaining() < 12) {
            throw invalid("RZX snapshot block is truncated");
        }
        long flags = block.readU32();
        if ((flags & ~(FLAG_EXTERNAL | FLAG_COMPRESSED)) != 0
                || (flags & (FLAG_EXTERNAL | FLAG_COMPRESSED)) == (FLAG_EXTERNAL | FLAG_COMPRESSED)) {
            throw invalid("RZX snapshot block contains unsupported flags");
        }
        String extension = block.readFixedAscii(4).toLowerCase(Locale.ROOT);
        long uncompressedLength = block.readU32();
        if ((flags & FLAG_EXTERNAL) != 0) {
            return readExternalSnapshot(rzxPath, block, extension);
        }
        byte[] stored = block.readBytes(block.remaining());
        byte[] image = (flags & FLAG_COMPRESSED) != 0
                ? inflate(stored, uncompressedLength, "RZX snapshot") : stored;
        if ((flags & FLAG_COMPRESSED) == 0 && image.length != uncompressedLength) {
            throw invalid("RZX snapshot length does not match its header");
        }
        return loadSnapshotImage(image, extension);
    }

    private static SpectrumState readExternalSnapshot(Path rzxPath, Cursor descriptor,
                                                      String extension) throws SnapshotException {
        if (descriptor.remaining() < 5) {
            throw invalid("RZX external snapshot descriptor is truncated");
        }
        long expectedCrc = descriptor.readU32();
        String name = descriptor.readNullTerminatedAscii();
        try {
            Path parent = rzxPath.toAbsolutePath().normalize().getParent().toRealPath();
            Path snapshotPath = parent.resolve(name).normalize();
            if (Path.of(name).isAbsolute() || !snapshotPath.startsWith(parent)) {
                throw invalid("RZX external snapshot path must stay beside the recording");
            }
            Path realSnapshotPath = snapshotPath.toRealPath();
            if (!realSnapshotPath.startsWith(parent)) {
                throw invalid("RZX external snapshot path must stay beside the recording");
            }
            long snapshotSize = Files.size(realSnapshotPath);
            if (snapshotSize > MAX_FILE_BYTES) {
                throw invalid("RZX external snapshot is too large");
            }
            byte[] bytes = Files.readAllBytes(realSnapshotPath);
            if (expectedCrc != 0) {
                CRC32 crc = new CRC32();
                crc.update(bytes);
                if (crc.getValue() != expectedCrc) {
                    throw invalid("RZX external snapshot checksum does not match");
                }
            }
            String snapshotExtension = realSnapshotPath.getFileName().toString().toLowerCase(Locale.ROOT);
            int dot = snapshotExtension.lastIndexOf('.');
            if (dot >= 0) {
                snapshotExtension = snapshotExtension.substring(dot + 1);
            } else {
                snapshotExtension = extension;
            }
            return loadSnapshotImage(bytes, snapshotExtension);
        } catch (IOException e) {
            throw new SnapshotException("Could not read RZX external snapshot: " + name, e);
        }
    }

    private static SpectrumState loadSnapshotImage(byte[] image, String extension) throws SnapshotException {
        if (!List.of("sna", "z80", "szx", "sp").contains(extension)) {
            throw invalid("Unsupported RZX snapshot format: " + extension);
        }
        Path temporarySnapshot = null;
        try {
            temporarySnapshot = Files.createTempFile("jspeccy-rzx-", "." + extension);
            Files.write(temporarySnapshot, image);
            return SnapshotFactory.getSnapshot(temporarySnapshot.toFile()).load(temporarySnapshot.toFile());
        } catch (IOException | IllegalArgumentException e) {
            throw new SnapshotException("Could not decode the snapshot embedded in the RZX file", e);
        } finally {
            if (temporarySnapshot != null) {
                try {
                    Files.deleteIfExists(temporarySnapshot);
                } catch (IOException ignored) {
                    // Do not conceal a parse failure with a cleanup failure.
                }
            }
        }
    }

    private static InputBlock readInput(Cursor block, byte[] previousInputs) throws SnapshotException {
        if (block.remaining() < 13) {
            throw invalid("RZX input recording block is truncated");
        }
        long frameCount = block.readU32();
        if (frameCount > MAX_RZX_FRAMES) {
            throw invalid("RZX input block exceeds the supported frame-count limit");
        }
        if (block.readU8() != 0) {
            throw invalid("RZX input recording reserved byte must be zero");
        }
        long tstatesAtStart = block.readU32();
        long flags = block.readU32();
        if ((flags & ~(FLAG_PROTECTED | FLAG_COMPRESSED)) != 0) {
            throw invalid("RZX input recording contains undefined flags");
        }
        if ((flags & FLAG_PROTECTED) != 0) {
            throw invalid("Protected RZX recordings are not supported");
        }
        byte[] stored = block.readBytes(block.remaining());
        byte[] data = (flags & FLAG_COMPRESSED) != 0
                ? inflate(stored, -1, "RZX input block") : stored;
        Cursor framesCursor = new Cursor(data);
        List<RzxFrame> frames = new ArrayList<>();
        byte[] lastInputs = previousInputs;
        if (frameCount > data.length / 4L) {
            throw invalid("RZX frame count exceeds the available input data");
        }
        for (long index = 0; index < frameCount; index++) {
            if (framesCursor.remaining() < 4) {
                throw invalid("RZX input frame is truncated");
            }
            int fetches = framesCursor.readU16();
            int inputCount = framesCursor.readU16();
            byte[] inputs;
            if (inputCount == REPEATED_INPUTS) {
                if (lastInputs == null) {
                    throw invalid("The first RZX input frame cannot repeat a previous frame");
                }
                inputs = lastInputs;
            } else {
                if (inputCount > framesCursor.remaining()) {
                    throw invalid("RZX input values exceed the available frame data");
                }
                inputs = framesCursor.readBytes(inputCount);
                lastInputs = inputs;
            }
            frames.add(new RzxFrame(fetches, inputs));
        }
        if (framesCursor.remaining() != 0) {
            throw invalid("RZX input block contains trailing frame data");
        }
        return new InputBlock(tstatesAtStart, frames, lastInputs);
    }

    private static byte[] inflate(byte[] stored, long expectedLength, String description)
            throws SnapshotException {
        if (expectedLength > MAX_DECOMPRESSED_BYTES) {
            throw invalid(description + " exceeds the decompression limit");
        }
        try (InflaterInputStream inflater = new InflaterInputStream(new java.io.ByteArrayInputStream(stored));
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[8192];
            int count;
            while ((count = inflater.read(buffer)) != -1) {
                if (output.size() > MAX_DECOMPRESSED_BYTES - count) {
                    throw invalid(description + " exceeds the decompression limit");
                }
                output.write(buffer, 0, count);
            }
            byte[] result = output.toByteArray();
            if (expectedLength >= 0 && result.length != expectedLength) {
                throw invalid(description + " decompressed length does not match its header");
            }
            return result;
        } catch (IOException e) {
            throw new SnapshotException("Could not decompress " + description, e);
        }
    }

    private static void writeCreatorBlock(ByteArrayOutputStream output) {
        writeU8(output, BLOCK_CREATOR);
        writeU32(output, 29);
        byte[] name = "JSpeccy".getBytes(StandardCharsets.US_ASCII);
        output.writeBytes(Arrays.copyOf(name, 20));
        writeU16(output, 1);
        writeU16(output, 1);
    }

    private static void writeSnapshotBlock(ByteArrayOutputStream output, byte[] snapshot) {
        writeU8(output, BLOCK_SNAPSHOT);
        writeU32(output, 17L + snapshot.length);
        writeU32(output, 0);
        output.writeBytes(new byte[]{'S', 'Z', 'X', 0});
        writeU32(output, snapshot.length);
        output.writeBytes(snapshot);
    }

    private static void writeInputBlock(ByteArrayOutputStream output, long tstatesAtStart,
                                        List<RzxFrame> frames) throws SnapshotException {
        ByteArrayOutputStream frameData = new ByteArrayOutputStream();
        byte[] previous = null;
        for (RzxFrame frame : frames) {
            byte[] inputs = frame.rawInputValues();
            boolean repeated = previous != null && Arrays.equals(previous, inputs);
            long nextFrameDataSize = (long) frameData.size() + 4 + (repeated ? 0 : inputs.length);
            if (nextFrameDataSize > MAX_FILE_BYTES - output.size() - 18L) {
                throw new SnapshotException("RZX recording exceeds the supported file-size limit");
            }
            writeU16(frameData, frame.instructionFetches());
            if (repeated) {
                writeU16(frameData, REPEATED_INPUTS);
            } else {
                writeU16(frameData, inputs.length);
                frameData.writeBytes(inputs);
                previous = inputs;
            }
        }
        long blockLength = 18L + frameData.size();
        if (blockLength > 0xffff_ffffL) {
            throw new SnapshotException("RZX input block is too large");
        }
        writeU8(output, BLOCK_INPUT);
        writeU32(output, blockLength);
        writeU32(output, frames.size());
        writeU8(output, 0);
        writeU32(output, tstatesAtStart);
        writeU32(output, 0);
        output.writeBytes(frameData.toByteArray());
    }

    private static void writeU8(ByteArrayOutputStream output, int value) {
        output.write(value & 0xff);
    }

    private static void writeU16(ByteArrayOutputStream output, int value) {
        writeU8(output, value);
        writeU8(output, value >>> 8);
    }

    private static void writeU32(ByteArrayOutputStream output, long value) {
        writeU8(output, (int) value);
        writeU8(output, (int) (value >>> 8));
        writeU8(output, (int) (value >>> 16));
        writeU8(output, (int) (value >>> 24));
    }

    private static SnapshotException invalid(String message) {
        return new SnapshotException(message);
    }

    private static int[] toUnsignedInts(byte[] bytes) {
        int[] values = new int[bytes.length];
        for (int index = 0; index < bytes.length; index++) {
            values[index] = bytes[index] & 0xff;
        }
        return values;
    }

    private record InputBlock(long tstatesAtStart, List<RzxFrame> frames, byte[] lastInputs) { }

    private static final class Cursor {
        private final byte[] data;
        private int position;

        private Cursor(byte[] data) {
            this.data = data;
        }

        private int position() {
            return position;
        }

        private int remaining() {
            return data.length - position;
        }

        private int readU8() throws SnapshotException {
            require(1);
            return data[position++] & 0xff;
        }

        private int readU16() throws SnapshotException {
            int low = readU8();
            return low | (readU8() << 8);
        }

        private long readU32() throws SnapshotException {
            long low = readU16();
            return low | ((long) readU16() << 16);
        }

        private byte[] readBytes(int length) throws SnapshotException {
            if (length < 0) {
                throw invalid("Negative length in RZX block");
            }
            require(length);
            byte[] result = Arrays.copyOfRange(data, position, position + length);
            position += length;
            return result;
        }

        private String readFixedAscii(int length) throws SnapshotException {
            byte[] bytes = readBytes(length);
            int end = 0;
            while (end < bytes.length && bytes[end] != 0) {
                end++;
            }
            return new String(bytes, 0, end, StandardCharsets.US_ASCII).toLowerCase(Locale.ROOT);
        }

        private String readNullTerminatedAscii() throws SnapshotException {
            int start = position;
            while (position < data.length && data[position] != 0) {
                position++;
            }
            if (position == data.length) {
                throw invalid("RZX external snapshot name is not terminated");
            }
            String value = new String(data, start, position - start, StandardCharsets.US_ASCII);
            position++;
            return value;
        }

        private void require(int length) throws SnapshotException {
            if (length > remaining()) {
                throw invalid("Unexpected end of RZX data");
            }
        }
    }
}
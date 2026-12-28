package timemachine;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import snapshots.SnapshotException;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.charset.StandardCharsets;
import java.util.zip.DeflaterOutputStream;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

class RzxCodecTest {

    @TempDir
    Path temporaryDirectory;

    @Test
    void parsesFramesAndExpandsRepeatedInputValues() throws Exception {
        byte[] frameData = bytes(
                3, 0, 2, 0, 0x12, 0x34,
                4, 0, 0xff, 0xff);
        Path file = writeRecording(temporaryDirectory.resolve("repeat.rzx"), 0, frameData, 2);

        RzxRecording recording = RzxCodec.read(file.toFile());

        assertNull(recording.initialSnapshot());
        assertEquals(2, recording.frames().size());
        assertEquals(3, recording.frames().get(0).instructionFetches());
        assertEquals(4, recording.frames().get(1).instructionFetches());
        assertArrayEquals(new byte[]{0x12, 0x34}, recording.frames().get(0).inputValues());
        assertArrayEquals(new byte[]{0x12, 0x34}, recording.frames().get(1).inputValues());
        assertEquals(1234, recording.tstatesAtStart());
    }

    @Test
    void parsesCompressedInputDataAndSkipsUnknownBlocks() throws Exception {
        byte[] frameData = bytes(9, 0, 1, 0, 0x56);
        Path file = writeRecording(temporaryDirectory.resolve("compressed.rzx"), 2,
                deflate(frameData), 1);

        RzxRecording recording = RzxCodec.read(file.toFile());

        assertEquals(9, recording.frames().getFirst().instructionFetches());
        assertArrayEquals(new byte[]{0x56}, recording.frames().getFirst().inputValues());
    }

    @Test
    void rejectsProtectedRecordingBlocks() throws Exception {
        Path file = writeRecording(temporaryDirectory.resolve("protected.rzx"), 1,
                bytes(1, 0, 0, 0), 1);

        assertThrows(SnapshotException.class, () -> RzxCodec.read(file.toFile()));
    }

    @Test
    void preservesMultipleInputRecordingBlocksAsSeparateSegments() throws Exception {
        ByteArrayOutputStream output = rzxHeader();
        writeInputBlock(output, 100, 0, bytes(1, 0, 0, 0), 1);
        writeInputBlock(output, 200, 0, bytes(2, 0, 0, 0), 1);
        Path file = temporaryDirectory.resolve("segments.rzx");
        Files.write(file, output.toByteArray());

        RzxRecording recording = RzxCodec.read(file.toFile());

        assertEquals(2, recording.segments().size());
        assertEquals(100, recording.segments().get(0).tstatesAtStart());
        assertEquals(200, recording.segments().get(1).tstatesAtStart());
        assertEquals(2, recording.frames().size());
    }

    @Test
    void rejectsExternalSnapshotPathTraversal() throws Exception {
        ByteArrayOutputStream output = rzxHeader();
        ByteArrayOutputStream descriptor = new ByteArrayOutputStream();
        writeU32(descriptor, 1);
        descriptor.writeBytes(new byte[]{'S', 'Z', 'X', 0});
        writeU32(descriptor, 0);
        writeU32(descriptor, 0);
        descriptor.writeBytes("../outside.szx\0".getBytes(StandardCharsets.US_ASCII));
        writeBlock(output, 0x30, descriptor.toByteArray());
        writeInputBlock(output, 0, 0, bytes(0, 0, 0, 0), 1);
        Path file = temporaryDirectory.resolve("traversal.rzx");
        Files.write(file, output.toByteArray());

        SnapshotException error = assertThrows(SnapshotException.class,
                () -> RzxCodec.read(file.toFile()));

        assertEquals("RZX external snapshot path must stay beside the recording", error.getMessage());
    }

    @Test
    void rejectsFrameCountsThatExceedTheParserLimit() throws Exception {
        int frameCount = 2_000_001;
        byte[] frameData = deflate(new byte[frameCount * 4]);
        Path file = writeRecording(temporaryDirectory.resolve("too-many-frames.rzx"), 2,
                frameData, frameCount);

        SnapshotException error = assertThrows(SnapshotException.class,
                () -> RzxCodec.read(file.toFile()));

        assertEquals("RZX input block exceeds the supported frame-count limit", error.getMessage());
    }

    private static Path writeRecording(Path file, int inputFlags, byte[] inputData,
                                       int frameCount) throws IOException {
        ByteArrayOutputStream output = rzxHeader();
        writeBlock(output, 0x55, new byte[0]);
        writeInputBlock(output, 1234, inputFlags, inputData, frameCount);
        Files.write(file, output.toByteArray());
        return file;
    }

    private static ByteArrayOutputStream rzxHeader() {
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        output.writeBytes(new byte[]{'R', 'Z', 'X', '!', 0, 13, 0, 0, 0, 0});
        byte[] creator = new byte[24];
        System.arraycopy("Test".getBytes(StandardCharsets.US_ASCII), 0, creator, 0, 4);
        writeBlock(output, 0x10, creator);
        return output;
    }

    private static void writeInputBlock(ByteArrayOutputStream output, long tstatesAtStart,
                                        int inputFlags, byte[] inputData, int frameCount) {
        ByteArrayOutputStream payload = new ByteArrayOutputStream();
        writeU32(payload, frameCount);
        payload.write(0);
        writeU32(payload, tstatesAtStart);
        writeU32(payload, inputFlags);
        payload.writeBytes(inputData);
        writeBlock(output, 0x80, payload.toByteArray());
    }

    private static byte[] deflate(byte[] data) throws IOException {
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        try (DeflaterOutputStream deflater = new DeflaterOutputStream(output)) {
            deflater.write(data);
        }
        return output.toByteArray();
    }

    private static byte[] bytes(int... values) {
        byte[] result = new byte[values.length];
        for (int index = 0; index < values.length; index++) {
            result[index] = (byte) values[index];
        }
        return result;
    }

    private static void writeBlock(ByteArrayOutputStream output, int id, byte[] payload) {
        output.write(id);
        writeU32(output, 5L + payload.length);
        output.writeBytes(payload);
    }

    private static void writeU32(ByteArrayOutputStream output, long value) {
        output.write((int) value & 0xff);
        output.write((int) (value >>> 8) & 0xff);
        output.write((int) (value >>> 16) & 0xff);
        output.write((int) (value >>> 24) & 0xff);
    }
}
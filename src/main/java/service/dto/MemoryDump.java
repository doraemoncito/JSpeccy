package service.dto;

import java.util.HexFormat;

/**
 * A read-only block of Spectrum memory captured from a running emulator.
 *
 * @param address start address the bytes were read from
 * @param data    the bytes read, in address order
 */
public record MemoryDump(int address, byte[] data) {

    /** Renders the captured bytes as lower-case hexadecimal. */
    public String hex() {
        return HexFormat.of().formatHex(data);
    }
}

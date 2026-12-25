package service.dto;

/**
 * One decoded character cell of the Spectrum screen.
 *
 * @param character the glyph resolved from the active character set, {@code '?'} when unknown
 * @param ink       ink colour, including the bright bit
 * @param paper     paper colour, including the bright bit
 * @param bright    whether the attribute cell has the bright bit set
 */
public record ScreenCell(char character, int ink, int paper, boolean bright) {
}

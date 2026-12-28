/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package snapshots;

import lombok.NonNull;

import java.io.File;
import java.util.Locale;

/**
 * @author jsanchez
 */
public class SnapshotFactory {

    private SnapshotFactory() {
        // This private constructor is intended to hide the implicit public constructor
    }

    public static SnapshotFile getSnapshot(@NonNull File file) {

        String name = file.getName().toLowerCase(Locale.ROOT);
        int extension = name.lastIndexOf('.');
        if (extension < 0) {
            throw new IllegalArgumentException("Snapshot file has no extension");
        }
        String format = name.substring(extension);
        return switch (format) {
            case ".sna" -> new SnapshotSNA();
            case ".z80" -> new SnapshotZ80();
            case ".szx" -> new SnapshotSZX();
            case ".sp" -> new SnapshotSP();
            case ".rzx" -> new SnapshotRZX();
            default -> throw new IllegalArgumentException(String.format("Unknown snapshot format: '%s'", format));
        };
    }

}

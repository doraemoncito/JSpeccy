package jspeccy;

import com.sun.jna.Library;
import com.sun.jna.Native;
import com.sun.jna.NativeLibrary;
import com.sun.jna.Pointer;
import com.sun.jna.Structure;

import java.awt.Font;
import java.awt.GraphicsEnvironment;
import java.awt.image.BufferedImage;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.function.ToDoubleFunction;

/** Formats menu rows using the actual macOS menu font, which AWT cannot override. */
final class McpMenuLabelFormatter {
    private static final String PADDING = "\u200a";
    private final ToDoubleFunction<String> width;
    private List<String> names = List.of();
    private List<String> prefixes = List.of();

    McpMenuLabelFormatter() {
        this(menuWidth());
    }

    McpMenuLabelFormatter(ToDoubleFunction<String> width) {
        this.width = width;
    }

    List<String> format(Map<String, Long> counts) {
        List<String> ordered = new ArrayList<>(counts.keySet());
        if (!ordered.equals(names)) {
            names = ordered;
            prefixes = prefixes(ordered);
        }
        long total = counts.values().stream().mapToLong(Long::longValue).sum();
        List<String> labels = new ArrayList<>(names.size());
        for (int i = 0; i < names.size(); i++) {
            long count = counts.get(names.get(i));
            double fraction = total == 0 ? 0 : (double) count / total;
            int filled = (int) Math.round(fraction * 10);
            String bar = "▪".repeat(filled) + "▫".repeat(10 - filled);
            labels.add(prefixes.get(i) + "[" + bar + "] "
                    + Math.round(fraction * 100) + "%  " + count);
        }
        return labels;
    }

    private List<String> prefixes(List<String> ordered) {
        List<String> displayNames = ordered.stream().map(McpMenuLabelFormatter::friendlyName).toList();
        double target = displayNames.stream().mapToDouble(name -> width.applyAsDouble(name + "  ["))
                .max().orElse(0);
        List<String> result = new ArrayList<>();
        for (String name : displayNames) {
            int low = 0;
            int high = 1;
            while (high < 4096 && width.applyAsDouble(name + "  " + PADDING.repeat(high) + "[") < target) {
                high *= 2;
            }
            while (low + 1 < high) {
                int mid = (low + high) / 2;
                if (width.applyAsDouble(name + "  " + PADDING.repeat(mid) + "[") < target) {
                    low = mid;
                } else {
                    high = mid;
                }
            }
            double lowError = Math.abs(target - width.applyAsDouble(name + "  " + PADDING.repeat(low) + "["));
            double highError = Math.abs(target - width.applyAsDouble(name + "  " + PADDING.repeat(high) + "["));
            result.add(name + "  " + PADDING.repeat(lowError <= highError ? low : high));
        }
        return result;
    }

    private static String friendlyName(String name) {
        StringBuilder result = new StringBuilder();
        for (String word : name.split("_")) {
            if (!result.isEmpty()) {
                result.append(' ');
            }
            if (word.equals("cpu") || word.equals("rom")) {
                result.append(word.toUpperCase(Locale.ROOT));
            } else if (!word.isEmpty()) {
                result.append(Character.toUpperCase(word.charAt(0))).append(word.substring(1));
            }
        }
        return result.toString();
    }

    private static ToDoubleFunction<String> menuWidth() {
        if (System.getProperty("os.name", "").toLowerCase(Locale.ROOT).startsWith("mac")
                && !GraphicsEnvironment.isHeadless()) {
            try {
                return new MacMenuWidth();
            } catch (RuntimeException | LinkageError e) {
                // Fall back to a standard proportional font if AppKit is unavailable.
            }
        }
        var image = new BufferedImage(1, 1, BufferedImage.TYPE_INT_ARGB);
        var graphics = image.createGraphics();
        try {
            var metrics = graphics.getFontMetrics(new Font(Font.DIALOG, Font.PLAIN, 13));
            return text -> metrics.stringWidth(text);
        } finally {
            graphics.dispose();
        }
    }

    interface ObjC extends Library {
        Pointer objc_getClass(String name);
        Pointer sel_registerName(String name);
        Pointer objc_msgSend(Pointer receiver, Pointer selector);
        Pointer objc_msgSend(Pointer receiver, Pointer selector, double value);
        Pointer objc_msgSend(Pointer receiver, Pointer selector, String value);
        Pointer objc_msgSend(Pointer receiver, Pointer selector, Pointer first, Pointer second);
        Size objc_msgSend(Pointer receiver, Pointer selector, Pointer value);
    }

    @Structure.FieldOrder({"width", "height"})
    public static class Size extends Structure implements Structure.ByValue {
        public double width;
        public double height;
    }

    static final class MacMenuWidth implements ToDoubleFunction<String> {
        private final ObjC objc;
        private final Pointer fontKey;
        private final Pointer newSelector;
        private final Pointer releaseSelector;
        private final Pointer stringSelector;
        private final Pointer sizeSelector;
        private final Pointer fontSelector;
        private final Pointer dictionarySelector;

        MacMenuWidth() {
            NativeLibrary appKit = NativeLibrary.getInstance("AppKit");
            fontKey = appKit.getGlobalVariableAddress("NSFontAttributeName").getPointer(0);
            objc = Native.load("objc", ObjC.class);
            newSelector = objc.sel_registerName("new");
            releaseSelector = objc.sel_registerName("release");
            stringSelector = objc.sel_registerName("stringWithUTF8String:");
            sizeSelector = objc.sel_registerName("sizeWithAttributes:");
            fontSelector = objc.sel_registerName("menuFontOfSize:");
            dictionarySelector = objc.sel_registerName("dictionaryWithObject:forKey:");
            if (fontKey == null || applyAsDouble(" ") <= 0) {
                throw new IllegalStateException("macOS menu font metrics are unavailable");
            }
        }

        @Override
        public double applyAsDouble(String text) {
            Pointer pool = objc.objc_msgSend(objc.objc_getClass("NSAutoreleasePool"), newSelector);
            try {
                Pointer font = objc.objc_msgSend(objc.objc_getClass("NSFont"), fontSelector, 0.0);
                Pointer attributes = objc.objc_msgSend(objc.objc_getClass("NSDictionary"),
                        dictionarySelector, font, fontKey);
                Pointer string = objc.objc_msgSend(objc.objc_getClass("NSString"), stringSelector, text);
                return objc.objc_msgSend(string, sizeSelector, attributes).width;
            } finally {
                objc.objc_msgSend(pool, releaseSelector);
            }
        }
    }
}

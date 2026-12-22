import java.util.Arrays;

/** Own stack (last in, first out) for undoing order edits. */
public class OrderStack {
    private String[] items = new String[4];
    private int size;

    /** Adds an edit to the top, growing the array if full. */
    void push(String item) {
        if (size == items.length) {
            items = Arrays.copyOf(items, size * 2);
        }
        items[size++] = item;
    }

    /** Removes and returns the latest edit, or null if empty. */
    String pop() {
        if (size == 0) {
            return null;
        }
        String item = items[--size];
        items[size] = null;
        return item;
    }
}

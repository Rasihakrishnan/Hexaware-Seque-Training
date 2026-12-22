/** Hash table with chaining: SKU -> product name. */
public class SkuTable {
    private static class Entry {
        String key;
        String value;
        Entry next;
        Entry(String key, String value, Entry next) {
            this.key = key;
            this.value = value;
            this.next = next;
        }
    }

    private final Entry[] buckets;

    SkuTable(int capacity) {
        buckets = new Entry[capacity];
    }

    /** Converts a key into a bucket number. */
    int indexOf(String key) {
        return Math.floorMod(key.hashCode(), buckets.length);
    }

    /** Adds or updates a SKU. A collision is added to the bucket's chain. */
    void put(String key, String value) {
        int i = indexOf(key);
        for (Entry e = buckets[i]; e != null; e = e.next) {
            if (e.key.equals(key)) {
                e.value = value;
                return;
            }
        }
        buckets[i] = new Entry(key, value, buckets[i]);
    }

    /** Returns the product name, or null if not found. */
    String get(String key) {
        for (Entry e = buckets[indexOf(key)]; e != null; e = e.next) {
            if (e.key.equals(key)) return e.value;
        }
        return null;
    }
}

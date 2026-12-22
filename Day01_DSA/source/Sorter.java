import java.util.Arrays;

/** Ranks orders by amount, highest first. */
public class Sorter {
    /** Bubble sort, O(n^2). Prints the first three passes when trace is true. */
    static void bubbleSort(Order[] a, boolean trace) {
        for (int pass = 1; pass < a.length; pass++) {
            boolean swapped = false;
            for (int i = 0; i < a.length - pass; i++) {
                if (a[i].amount < a[i + 1].amount) {
                    Order temp = a[i];
                    a[i] = a[i + 1];
                    a[i + 1] = temp;
                    swapped = true;
                }
            }
            if (trace && pass <= 3) {
                System.out.println("Bubble pass " + pass + ": " + amounts(a));
            }
            if (!swapped) {
                break;
            }
        }
    }

    /** Bottom-up merge sort, O(n log n). Each pass doubles the block size. */
    static void mergeSort(Order[] a, boolean trace) {
        Order[] temp = new Order[a.length];
        int pass = 1;
        for (int width = 1; width < a.length; width *= 2) {
            for (int start = 0; start < a.length; start += 2 * width) {
                merge(a, temp, start, Math.min(start + width, a.length), Math.min(start + 2 * width, a.length));
            }
            if (trace && pass <= 3) {
                System.out.println("Merge pass " + pass + ": " + amounts(a));
            }
            pass++;
        }
    }

    /** Merges the sorted blocks [start, mid) and [mid, end). */
    private static void merge(Order[] a, Order[] temp, int start, int mid, int end) {
        int i = start;
        int j = mid;
        for (int k = start; k < end; k++) {
            if (i < mid && (j >= end || a[i].amount >= a[j].amount)) {
                temp[k] = a[i++];
            } else {
                temp[k] = a[j++];
            }
        }
        System.arraycopy(temp, start, a, start, end - start);
    }

    /** Returns only the amounts, for printing. */
    static String amounts(Order[] a) {
        return Arrays.toString(Arrays.stream(a).mapToInt(o -> (int) o.amount).toArray());
    }
}

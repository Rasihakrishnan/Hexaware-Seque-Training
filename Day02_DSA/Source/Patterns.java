import java.util.*;

/** Sliding window and two pointer solutions. */
public class Patterns {
    /** Returns the start index of the window with the largest total. O(n). */
    static int busiestWindow(int[] requests, int size) {
        long sum = 0;
        for (int i = 0; i < size; i++) sum += requests[i];
        long best = sum;
        int start = 0;
        for (int i = size; i < requests.length; i++) {
            sum += requests[i] - requests[i - size];
            if (sum > best) {
                best = sum;
                start = i - size + 1;
            }
        }
        return start;
    }

    /** Pairs adding up to target in a sorted array of distinct values. O(n). */
    static List<String> findPairs(int[] values, int target) {
        List<String> pairs = new ArrayList<>();
        int left = 0;
        int right = values.length - 1;
        while (left < right) {
            int sum = values[left] + values[right];
            if (sum == target) pairs.add("(" + values[left++] + ", " + values[right--] + ")");
            else if (sum < target) left++;
            else right--;
        }
        return pairs;
    }
}

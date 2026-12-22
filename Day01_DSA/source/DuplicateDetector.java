import java.util.*;

/** Flags repeat submissions using a HashSet. Time O(n) average, space O(n). */
public class DuplicateDetector {
    /** Same customer, amount and minute means duplicate. */
    static List<Order> findDuplicates(Order[] orders) {
        Set<String> seen = new HashSet<>();
        List<Order> duplicates = new ArrayList<>();
        for (Order o : orders) {
            String key = o.customerId + "|" + o.amount + "|" + o.createdAt.substring(0, 16);
            if (!seen.add(key)) {
                duplicates.add(o);
            }
        }
        return duplicates;
    }
}

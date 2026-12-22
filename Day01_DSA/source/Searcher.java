/** Finds an order by its ID. */
public class Searcher {
    /** Checks each order in turn: O(n). */
    static Order linearSearch(Order[] orders, int id) {
        for (Order order : orders) {
            if (order.orderId == id) {
                return order;
            }
        }
        return null;
    }

    /** Halves the range each step: O(log n). The array must be sorted by ID. */
    static Order binarySearch(Order[] orders, int id) {
        int low = 0;
        int high = orders.length - 1;
        while (low <= high) {
            int mid = (low + high) / 2;
            if (orders[mid].orderId == id) {
                return orders[mid];
            }
            if (orders[mid].orderId < id) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }
        return null;
    }
}

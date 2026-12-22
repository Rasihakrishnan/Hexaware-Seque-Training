/** One customer order. */
public class Order {
    final int orderId;
    final int customerId;
    final double amount;
    final String createdAt;   // yyyy-MM-ddTHH:mm:ss

    Order(int orderId, int customerId, double amount, String createdAt) {
        this.orderId = orderId;
        this.customerId = customerId;
        this.amount = amount;
        this.createdAt = createdAt;
    }

    public String toString() {
        return orderId + "," + customerId + "," + amount + "," + createdAt;
    }
}

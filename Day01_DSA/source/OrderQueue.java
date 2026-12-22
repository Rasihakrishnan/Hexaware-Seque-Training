/** Own queue (first in, first out) for the dispatch line. */
public class OrderQueue {
    private static class Node {
        String value;
        Node next;
        Node(String value) { this.value = value; }
    }

    private Node front;
    private Node rear;

    /** Adds an order at the back. */
    void enqueue(String value) {
        Node node = new Node(value);
        if (rear == null) {
            front = node;
        } else {
            rear.next = node;
        }
        rear = node;
    }

    /** Removes and returns the front order, or null if empty. */
    String dequeue() {
        if (front == null) {
            return null;
        }
        String value = front.value;
        front = front.next;
        if (front == null) {
            rear = null;
        }
        return value;
    }
}

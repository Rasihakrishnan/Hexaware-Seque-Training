import java.io.IOException;
import java.util.*;

/** Runs all five tasks. */
public class Main {
    public static void main(String[] args) throws IOException {
        OrderData.generate("orders.csv", 50000);
        Order[] orders = OrderData.load("orders.csv");
        System.out.println("Loaded " + orders.length + " orders");

        System.out.println("\n--- Task 1: Search ---");
        Arrays.sort(orders, Comparator.comparingInt((Order o) -> o.orderId));
        System.out.println("Linear: " + Searcher.linearSearch(orders, 45000));
        System.out.println("Binary: " + Searcher.binarySearch(orders, 45000));
        long t0 = System.nanoTime();
        for (int i = 1; i <= 1000; i++) Searcher.linearSearch(orders, i * 50);
        long t1 = System.nanoTime();
        for (int i = 1; i <= 1000; i++) Searcher.binarySearch(orders, i * 50);
        long t2 = System.nanoTime();
        System.out.printf("1000 searches: linear %.2f ms, binary %.2f ms%n", (t1 - t0) / 1e6, (t2 - t1) / 1e6);

        System.out.println("\n--- Task 2: Sorting ---");
        Order[] small = Arrays.copyOf(orders, 8);
        System.out.println("Input:         " + Sorter.amounts(small));
        Sorter.bubbleSort(small.clone(), true);
        Sorter.mergeSort(small.clone(), true);
        Order[] a = Arrays.copyOf(orders, 10000);
        Order[] b = a.clone();
        Order[] c = a.clone();
        long s0 = System.nanoTime();
        Sorter.bubbleSort(a, false);
        long s1 = System.nanoTime();
        Sorter.mergeSort(b, false);
        long s2 = System.nanoTime();
        Arrays.sort(c, Comparator.comparingDouble((Order o) -> o.amount).reversed());
        long s3 = System.nanoTime();
        System.out.printf("10000 records: bubble %.1f ms, merge %.1f ms, built-in %.1f ms%n",
                (s1 - s0) / 1e6, (s2 - s1) / 1e6, (s3 - s2) / 1e6);
        System.out.println("Results match: " + (Sorter.amounts(a).equals(Sorter.amounts(c))
                && Sorter.amounts(b).equals(Sorter.amounts(c))));

        System.out.println("\n--- Task 3: Duplicates ---");
        List<Order> duplicates = DuplicateDetector.findDuplicates(orders);
        System.out.println("Found " + duplicates.size());
        for (int i = 0; i < Math.min(3, duplicates.size()); i++) System.out.println(duplicates.get(i));

        System.out.println("\n--- Task 4: Stack and Queue ---");
        OrderStack stack = new OrderStack();
        stack.push("Qty 1 -> 2");
        stack.push("Address changed");
        System.out.println("Own stack undo: " + stack.pop());
        OrderQueue queue = new OrderQueue();
        queue.enqueue("Order 101");
        queue.enqueue("Order 102");
        System.out.println("Own queue dispatch: " + queue.dequeue());
        Deque<String> builtInStack = new ArrayDeque<>();
        builtInStack.push("Qty 1 -> 2");
        builtInStack.push("Address changed");
        System.out.println("ArrayDeque undo: " + builtInStack.pop());
        Queue<String> builtInQueue = new ArrayDeque<>();
        builtInQueue.offer("Order 101");
        builtInQueue.offer("Order 102");
        System.out.println("ArrayDeque dispatch: " + builtInQueue.poll());

        System.out.println("\n--- Task 5: Refund change ---");
        int[] rupees = {500, 200, 100, 50, 20, 10, 5, 2, 1};
        System.out.println("Greedy 788: " + ChangeMaker.greedy(rupees, 788));
        int[] odd = {4, 3, 1};
        System.out.println("Coins {4,3,1}, amount 6");
        System.out.println("Greedy (not minimum): " + ChangeMaker.greedy(odd, 6));
        System.out.println("Dynamic programming:  " + ChangeMaker.dynamic(odd, 6));
    }
}

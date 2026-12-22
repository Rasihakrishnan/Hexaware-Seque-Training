import java.util.*;

/** Runs all five tasks. */
public class Main {
    public static void main(String[] args) {
        System.out.println("--- Task 1: Category BST ---");
        String[] names = {"Kitchen", "Electronics", "Sports", "Books", "Grocery", "Music", "Toys", "Beauty",
                "Clothing", "Furniture", "Health", "Laptops", "Office", "Pets", "Watches"};
        CategoryTree tree = new CategoryTree();
        for (String n : names) tree.insert(n);
        System.out.println("Inorder:   " + tree.traverse("in"));
        System.out.println("Preorder:  " + tree.traverse("pre"));
        System.out.println("Postorder: " + tree.traverse("post"));
        System.out.println("Search Toys: " + tree.search("Toys") + ", Search Garden: " + tree.search("Garden"));

        System.out.println("\n--- Task 2: SKU look-up ---");
        SkuTable demo = new SkuTable(16);
        demo.put("SKU-Aa", "Keyboard");
        demo.put("SKU-BB", "Mouse");
        System.out.println("Buckets: " + demo.indexOf("SKU-Aa") + " and " + demo.indexOf("SKU-BB") + " (collision)");
        System.out.println("Values: " + demo.get("SKU-Aa") + ", " + demo.get("SKU-BB"));
        SkuTable own = new SkuTable(131072);
        Map<String, String> builtIn = new HashMap<>();
        String[] keys = new String[100000];
        for (int i = 0; i < keys.length; i++) {
            keys[i] = "SKU" + i;
            own.put(keys[i], "Item " + i);
            builtIn.put(keys[i], "Item " + i);
        }
        long t0 = System.nanoTime();
        for (String k : keys) own.get(k);
        long t1 = System.nanoTime();
        for (String k : keys) builtIn.get(k);
        long t2 = System.nanoTime();
        System.out.printf("100000 look-ups: own %.1f ms, HashMap %.1f ms%n", (t1 - t0) / 1e6, (t2 - t1) / 1e6);

        System.out.println("\n--- Task 3: Deployment order ---");
        DependencyGraph graph = new DependencyGraph();
        graph.addDependency("cart", "pricing");
        graph.addDependency("pricing", "inventory");
        graph.addDependency("inventory", "database");
        graph.addDependency("checkout", "cart");
        System.out.println("Order: " + graph.deploymentOrder());
        graph.addDependency("database", "cart");
        System.out.println("After adding database -> cart: "
                + (graph.deploymentOrder() == null ? "Circular dependency detected" : "OK"));

        System.out.println("\n--- Task 4: Busiest 3 hours ---");
        int[] requests = new int[24 * 60];   // one value per minute
        Random random = new Random(1);
        for (int i = 0; i < requests.length; i++) {
            int hour = i / 60;
            requests[i] = (hour >= 18 && hour < 21 ? 900 : 200) + random.nextInt(100);
        }
        int start = Patterns.busiestWindow(requests, 180);
        int end = start + 180;
        System.out.printf("Busiest window: %02d:%02d to %02d:%02d%n", start / 60, start % 60, end / 60, end % 60);

        System.out.println("\n--- Task 5: Gift card pairs ---");
        int[] values = {100, 200, 300, 450, 550, 700, 800, 900};
        System.out.println("Values: " + Arrays.toString(values) + ", target 1000");
        System.out.println("Pairs: " + Patterns.findPairs(values, 1000));
    }
}

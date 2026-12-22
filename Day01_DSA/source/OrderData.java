import java.io.*;
import java.util.*;

/** Creates and loads orders.csv. */
public class OrderData {
    /** Writes sample orders; every 5000th order repeats the previous one (a duplicate). */
    static void generate(String file, int count) throws IOException {
        Random random = new Random(1);
        try (PrintWriter out = new PrintWriter(file)) {
            out.println("orderId,customerId,amount,createdAt");
            String previous = "";
            for (int i = 1; i <= count; i++) {
                String data = (1 + random.nextInt(5000)) + "," + (100 + random.nextInt(9900)) + ".0,"
                        + String.format("2026-12-01T%02d:%02d:%02d", random.nextInt(24), random.nextInt(60), random.nextInt(60));
                if (i % 5000 == 0) {
                    data = previous;
                }
                out.println(i + "," + data);
                previous = data;
            }
        }
    }

    /** Reads the CSV file into an array. */
    static Order[] load(String file) throws IOException {
        List<Order> orders = new ArrayList<>();
        try (BufferedReader in = new BufferedReader(new FileReader(file))) {
            in.readLine(); // header
            String line;
            while ((line = in.readLine()) != null) {
                String[] p = line.split(",");
                orders.add(new Order(Integer.parseInt(p[0]), Integer.parseInt(p[1]), Double.parseDouble(p[2]), p[3]));
            }
        }
        return orders.toArray(new Order[0]);
    }
}

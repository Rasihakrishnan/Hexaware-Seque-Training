import java.util.*;

/** Services and the order in which they must be deployed. */
public class DependencyGraph {
    private final Map<String, List<String>> next = new LinkedHashMap<>();
    private final Map<String, Integer> waiting = new LinkedHashMap<>();

    /** Records that service depends on required, so required is deployed first. */
    void addDependency(String service, String required) {
        next.putIfAbsent(service, new ArrayList<>());
        next.putIfAbsent(required, new ArrayList<>());
        waiting.putIfAbsent(required, 0);
        next.get(required).add(service);
        waiting.merge(service, 1, Integer::sum);
    }

    /** BFS topological sort. Returns null if there is a circular dependency. */
    List<String> deploymentOrder() {
        Map<String, Integer> left = new HashMap<>(waiting);
        Queue<String> ready = new ArrayDeque<>();
        for (String s : waiting.keySet()) {
            if (left.get(s) == 0) ready.offer(s);
        }
        List<String> order = new ArrayList<>();
        while (!ready.isEmpty()) {
            String s = ready.poll();
            order.add(s);
            for (String n : next.get(s)) {
                left.put(n, left.get(n) - 1);
                if (left.get(n) == 0) ready.offer(n);
            }
        }
        return order.size() == next.size() ? order : null;
    }
}

import java.util.*;

/** Binary Search Tree of category names. */
public class CategoryTree {
    private static class Node {
        String name;
        Node left;
        Node right;
        Node(String name) { this.name = name; }
    }

    private Node root;

    /** Adds a category; duplicates are ignored. */
    void insert(String name) {
        root = insert(root, name);
    }

    private Node insert(Node node, String name) {
        if (node == null) return new Node(name);
        int c = name.compareTo(node.name);
        if (c < 0) node.left = insert(node.left, name);
        else if (c > 0) node.right = insert(node.right, name);
        return node;
    }

    /** Returns true if the category exists. O(h), where h is the tree height. */
    boolean search(String name) {
        Node node = root;
        while (node != null) {
            int c = name.compareTo(node.name);
            if (c == 0) return true;
            node = c < 0 ? node.left : node.right;
        }
        return false;
    }

    /** Returns the names in "in", "pre" or "post" order. */
    List<String> traverse(String order) {
        List<String> result = new ArrayList<>();
        walk(root, order, result);
        return result;
    }

    private void walk(Node node, String order, List<String> result) {
        if (node == null) return;
        if (order.equals("pre")) result.add(node.name);
        walk(node.left, order, result);
        if (order.equals("in")) result.add(node.name);
        walk(node.right, order, result);
        if (order.equals("post")) result.add(node.name);
    }
}

import java.util.*;

/** Finds notes/coins for a refund amount. */
public class ChangeMaker {
    /** Takes the largest value that fits. coins must be sorted from high to low and include 1. */
    static List<Integer> greedy(int[] coins, int amount) {
        List<Integer> result = new ArrayList<>();
        for (int coin : coins) {
            while (amount >= coin) {
                result.add(coin);
                amount -= coin;
            }
        }
        return result;
    }

    /** Dynamic programming: best answer for every value up to amount. coins must include 1. */
    static List<Integer> dynamic(int[] coins, int amount) {
        int[] count = new int[amount + 1];
        int[] last = new int[amount + 1];
        for (int value = 1; value <= amount; value++) {
            count[value] = Integer.MAX_VALUE;
            for (int coin : coins) {
                if (coin <= value && count[value - coin] + 1 < count[value]) {
                    count[value] = count[value - coin] + 1;
                    last[value] = coin;
                }
            }
        }
        List<Integer> result = new ArrayList<>();
        for (int value = amount; value > 0; value -= last[value]) {
            result.add(last[value]);
        }
        return result;
    }
}

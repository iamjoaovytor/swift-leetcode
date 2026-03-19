// MARK: - Coin Change
// Link: https://leetcode.com/problems/coin-change/
// Difficulty: Medium
//
// Given coins of different denominations and a total amount,
// return the fewest number of coins needed to make the amount.
// If impossible, return -1.

// MARK: - Approach: Bottom-Up DP
// dp[i] = fewest number of coins to make value i.
// For each value i, try each coin: dp[i] = min(dp[i], dp[i - coin] + 1)
//
// Example: coins = [1, 3, 4], amount = 6
// dp[0] = 0 (no coins for value 0)
// dp[1] = 1 (1)
// dp[2] = 2 (1+1)
// dp[3] = 1 (3)
// dp[4] = 1 (4)
// dp[5] = 2 (4+1 or 3+2... but 3+1+1=3 coins, 4+1=2 coins)
// dp[6] = 2 (3+3)
//
// The key: for dp[6], try coin=1: dp[5]+1=3, coin=3: dp[3]+1=2, coin=4: dp[2]+1=3
// Minimum = 2

// MARK: - Complexity
// Time: O(amount * coins.count)
// Space: O(amount)

// MARK: - Solution
func coinChange(_ coins: [Int], _ amount: Int) -> Int {
    // dp[i] = fewest coins for value i
    // Initialize with amount+1 (impossible) as sentinel
    var dp = Array(repeating: amount + 1, count: amount + 1)
    dp[0] = 0

    guard amount > 0 else { return 0 }
    for i in 1...amount {
        for coin in coins {
            if coin <= i {
                dp[i] = min(dp[i], dp[i - coin] + 1)
            }
        }
    }

    return dp[amount] > amount ? -1 : dp[amount]
}

// MARK: - Tests
assert(coinChange([1, 5, 10, 25], 30) == 2)  // 25 + 5
assert(coinChange([1, 3, 4], 6) == 2)         // 3 + 3
assert(coinChange([2], 3) == -1)               // impossible
assert(coinChange([1], 0) == 0)                // no coins needed
assert(coinChange([1, 2, 5], 11) == 3)         // 5 + 5 + 1

print("Coin Change: all tests passed!")

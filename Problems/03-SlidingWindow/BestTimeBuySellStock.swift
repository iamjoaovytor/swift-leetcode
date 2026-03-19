// MARK: - Best Time to Buy and Sell Stock
// Link: https://leetcode.com/problems/best-time-to-buy-and-sell-stock/
// Difficulty: Easy
//
// Given an array where prices[i] is the stock price on day i,
// find the maximum profit by buying and selling on different days.
// You can only buy BEFORE selling (can't sell in the past).

// MARK: - Approach
// Track the lowest price seen so far (best day to buy).
// For each day, calculate the profit if selling on that day.
// Update the maximum profit.
//
// Example: [7, 1, 5, 3, 6, 4]
// - day 0: price=7, min=7, profit=0
// - day 1: price=1, min=1, profit=0
// - day 2: price=5, min=1, profit=4 (bought at 1, sell at 5)
// - day 3: price=3, min=1, profit=4
// - day 4: price=6, min=1, profit=5 (bought at 1, sell at 6) <- max!
// - day 5: price=4, min=1, profit=5

// MARK: - Complexity
// Time: O(n) - single pass through the array
// Space: O(1) - just two variables

// MARK: - Solution
func maxProfit(_ prices: [Int]) -> Int {
    var minPrice = Int.max
    var maxProfit = 0

    for price in prices {
        minPrice = min(minPrice, price)
        maxProfit = max(maxProfit, price - minPrice)
    }

    return maxProfit
}

// MARK: - Tests
assert(maxProfit([7, 1, 5, 3, 6, 4]) == 5)  // buy day 1 (1), sell day 4 (6)
assert(maxProfit([7, 6, 4, 3, 1]) == 0)       // prices only drop, don't buy
assert(maxProfit([1, 2]) == 1)
assert(maxProfit([2, 1, 4]) == 3)

print("Best Time to Buy and Sell Stock: all tests passed!")

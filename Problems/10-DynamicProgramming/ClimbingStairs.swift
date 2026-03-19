// MARK: - Climbing Stairs
// Link: https://leetcode.com/problems/climbing-stairs/
// Difficulty: Easy
//
// You are climbing a staircase with n steps. At each step, you can climb 1 or 2 steps.
// How many distinct ways can you reach the top?

// MARK: - Approach
// It's literally Fibonacci! To reach step n, you can:
// - Come from step n-1 (1 step)
// - Come from step n-2 (2 steps)
// So: dp[n] = dp[n-1] + dp[n-2]
//
// Example: n = 5
// dp[1] = 1 (only one way: 1)
// dp[2] = 2 (1+1 or 2)
// dp[3] = 3 (1+1+1, 1+2, 2+1)
// dp[4] = 5
// dp[5] = 8

// MARK: - Complexity
// Time: O(n)
// Space: O(1) in the optimized version

// MARK: - Solution with DP array (more didactic)
func climbStairsDP(_ n: Int) -> Int {
    if n <= 2 { return n }
    var dp = Array(repeating: 0, count: n + 1)
    dp[1] = 1
    dp[2] = 2
    for i in 3...n {
        dp[i] = dp[i - 1] + dp[i - 2]
    }
    return dp[n]
}

// MARK: - Optimized O(1) space solution
func climbStairs(_ n: Int) -> Int {
    if n <= 2 { return n }
    var prev2 = 1 // dp[i-2]
    var prev1 = 2 // dp[i-1]
    for _ in 3...n {
        let current = prev1 + prev2
        prev2 = prev1
        prev1 = current
    }
    return prev1
}

// MARK: - Tests
assert(climbStairs(1) == 1)
assert(climbStairs(2) == 2)
assert(climbStairs(3) == 3)
assert(climbStairs(4) == 5)
assert(climbStairs(5) == 8)
assert(climbStairs(10) == 89)

print("Climbing Stairs: all tests passed!")

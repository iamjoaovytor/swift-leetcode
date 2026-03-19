# Dynamic Programming

## Concept
Solve problems by breaking them into smaller subproblems and storing results
to avoid recomputation. If you see overlapping subproblems, think DP.

## Two approaches

### 1. Top-Down (Memoization)
Start from the big problem, solve recursively and cache results.

```swift
var memo: [Int: Int] = [:]

func fib(_ n: Int) -> Int {
    if n <= 1 { return n }
    if let cached = memo[n] { return cached }
    memo[n] = fib(n - 1) + fib(n - 2)
    return memo[n]!
}
```

### 2. Bottom-Up (Tabulation)
Start from base cases and build up to the final result. Usually more efficient.

```swift
func fib(_ n: Int) -> Int {
    if n <= 1 { return n }
    var dp = Array(repeating: 0, count: n + 1)
    dp[1] = 1
    for i in 2...n {
        dp[i] = dp[i - 1] + dp[i - 2]
    }
    return dp[n]
}
```

### 3. Optimized Bottom-Up (O(1) space)
When you only need the last K states:

```swift
func fib(_ n: Int) -> Int {
    if n <= 1 { return n }
    var prev2 = 0, prev1 = 1
    for _ in 2...n {
        let current = prev1 + prev2
        prev2 = prev1
        prev1 = current
    }
    return prev1
}
```

## How to identify DP problems

1. **Asks "how many ways/paths?"** -> probably DP
2. **Asks "maximum/minimum of..."** -> probably DP
3. **Choices at each step** (take or skip) -> DP
4. **Overlapping subproblems** -> DP (vs Greedy where they don't overlap)

## Common categories

| Category | Example | Typical recurrence |
|----------|---------|-------------------|
| 1D Linear | Climbing Stairs | dp[i] = dp[i-1] + dp[i-2] |
| Knapsack | Coin Change | dp[i] = min(dp[i], dp[i-coin] + 1) |
| Grid | Unique Paths | dp[i][j] = dp[i-1][j] + dp[i][j-1] |
| String | LCS | dp[i][j] based on dp[i-1][j-1], dp[i-1][j], dp[i][j-1] |
| Interval | Burst Balloons | dp[i][j] = max over k between i and j |

## Framework for solving

1. **Define the state**: what does dp[i] (or dp[i][j]) represent?
2. **Write the recurrence**: how does dp[i] depend on previous states?
3. **Identify base cases**: dp[0] = ?, dp[1] = ?
4. **Determine fill order**: left to right? diagonal?
5. **Optimize space** if possible

## Typical complexity
- Time: O(n) to O(n^2) depending on the problem
- Space: O(n) or O(1) with optimization

## Classic problems (study order)
1. Climbing Stairs (Easy) - simplest DP, same as Fibonacci
2. House Robber (Medium) - take/skip decision
3. Coin Change (Medium) - classic Knapsack
4. Longest Increasing Subsequence (Medium) - subsequence
5. Longest Common Subsequence (Medium) - 2D DP with strings
6. Unique Paths (Medium) - grid DP
7. Edit Distance (Medium) - classic 2D DP

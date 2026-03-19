# Greedy Algorithms

## Concept
At each step, make the locally optimal choice, hoping it leads to the global optimum.
Unlike DP, it doesn't backtrack and doesn't explore all options.

## When does it work?
- When the **greedy choice** is safe (never worsens the result)
- When the problem has **optimal substructure** (optimal subproblem leads to optimal solution)
- Usually requires a **proof** that the greedy strategy works

## Generic template

```swift
func greedy(_ items: [Item]) -> Result {
    // 1. Sort or organize the data
    let sorted = items.sorted(by: someOrder)

    // 2. Iterate and make the best local choice
    var result = initialValue
    for item in sorted {
        if canTake(item) {
            result = update(result, item)
        }
    }
    return result
}
```

## Classic examples

### Merge Intervals
Sort by start, merge if overlapping.
```swift
func merge(_ intervals: [[Int]]) -> [[Int]] {
    let sorted = intervals.sorted { $0[0] < $1[0] }
    var result: [[Int]] = [sorted[0]]

    for interval in sorted.dropFirst() {
        if interval[0] <= result.last![1] {
            result[result.count - 1][1] = max(result.last![1], interval[1])
        } else {
            result.append(interval)
        }
    }
    return result
}
```

### Jump Game
Track the maximum reach at each step.
```swift
func canJump(_ nums: [Int]) -> Bool {
    var maxReach = 0
    for i in 0..<nums.count {
        if i > maxReach { return false }
        maxReach = max(maxReach, i + nums[i])
    }
    return true
}
```

## Greedy vs DP

| Aspect | Greedy | DP |
|--------|--------|----|
| Choice | Local, no backtracking | Explores all |
| Subproblems | Doesn't repeat | Repeats and caches |
| Proof | Must prove it works | Always works if modeled |
| Efficiency | Usually O(n log n) | Usually O(n^2) or more |

## Tip
If you can't prove greedy works, use DP.
Wrong greedy gives wrong answers silently.

## Typical complexity
- Time: O(n log n) due to sorting, or O(n) if already sorted
- Space: O(1) to O(n)

## Classic problems
- Jump Game (Medium)
- Jump Game II (Medium)
- Merge Intervals (Medium)
- Gas Station (Medium)
- Task Scheduler (Medium)
- Partition Labels (Medium)

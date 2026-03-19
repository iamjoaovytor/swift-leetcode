# Backtracking

## Concept
Build solutions incrementally, abandoning ("backtracking") paths that don't lead
to a valid solution. It's basically DFS with "undo" at each step.

## Classic template

```swift
func backtrack(_ candidates: [Int], _ current: inout [Int], _ result: inout [[Int]], _ start: Int) {
    // Base case: stopping condition
    if /* condition met */ {
        result.append(current)
        return
    }

    for i in start..<candidates.count {
        // Choose
        current.append(candidates[i])

        // Explore
        backtrack(candidates, &current, &result, i + 1)

        // Undo (backtrack)
        current.removeLast()
    }
}
```

## Common patterns

### Subsets (all subsets)
```swift
// For [1,2,3] generates: [], [1], [1,2], [1,2,3], [1,3], [2], [2,3], [3]
func subsets(_ nums: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    var current: [Int] = []

    func backtrack(_ start: Int) {
        result.append(current)  // every combination is valid
        for i in start..<nums.count {
            current.append(nums[i])
            backtrack(i + 1)
            current.removeLast()
        }
    }

    backtrack(0)
    return result
}
```

### Permutations (all orderings)
```swift
// For [1,2,3] generates: [1,2,3], [1,3,2], [2,1,3], [2,3,1], [3,1,2], [3,2,1]
func permutations(_ nums: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    var current: [Int] = []
    var used = Array(repeating: false, count: nums.count)

    func backtrack() {
        if current.count == nums.count {
            result.append(current)
            return
        }
        for i in 0..<nums.count {
            if used[i] { continue }
            used[i] = true
            current.append(nums[i])
            backtrack()
            current.removeLast()
            used[i] = false
        }
    }

    backtrack()
    return result
}
```

## Difference: Subsets vs Permutations vs Combinations
- **Subsets**: order doesn't matter, use `start` to avoid duplicates
- **Permutations**: order matters, use `used[]` to track used elements
- **Combinations**: like subsets, but with fixed size k

## Pruning tips
Add conditions before the loop to cut useless branches:

```swift
// If the sum already exceeds the target, no need to continue
if currentSum > target { return }

// If there are duplicates, skip to avoid repeated results
if i > start && candidates[i] == candidates[i - 1] { continue }
```

## Typical complexity
- Time: O(2^n) for subsets, O(n!) for permutations
- Space: O(n) for the recursion stack

## Classic problems
- Subsets (Medium)
- Permutations (Medium)
- Combination Sum (Medium)
- Letter Combinations of a Phone Number (Medium)
- N-Queens (Hard)
- Sudoku Solver (Hard)

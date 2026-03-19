// MARK: - Subsets
// Link: https://leetcode.com/problems/subsets/
// Difficulty: Medium
//
// Given an array of unique integers, return all possible subsets.
// The result must not contain duplicate subsets.

// MARK: - Approach: Backtracking
// For each element, we have two choices: include or exclude.
// This generates a binary decision tree with 2^n leaves.
//
// Example: [1, 2, 3]
//                   []
//              /          \
//           [1]            []
//          /    \         /    \
//       [1,2]   [1]    [2]    []
//       /  \    / \    / \    / \
//   [1,2,3][1,2][1,3][1][2,3][2][3][]
//
// Results: [], [1], [2], [3], [1,2], [1,3], [2,3], [1,2,3]

// MARK: - Complexity
// Time: O(n * 2^n) - 2^n subsets, each takes O(n) to copy
// Space: O(n) recursion stack

// MARK: - Solution
func subsets(_ nums: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    var current: [Int] = []

    func backtrack(_ start: Int) {
        result.append(current) // every state is a valid subset

        for i in start..<nums.count {
            current.append(nums[i])      // choose
            backtrack(i + 1)              // explore
            current.removeLast()          // undo (backtrack)
        }
    }

    backtrack(0)
    return result
}

// MARK: - Iterative solution (bit manipulation)
// Each subset corresponds to an n-bit binary number.
// Bit 1 = include the element, bit 0 = exclude.
func subsetsIterative(_ nums: [Int]) -> [[Int]] {
    let n = nums.count
    var result: [[Int]] = []

    // 2^n combinations
    for mask in 0..<(1 << n) {
        var subset: [Int] = []
        for i in 0..<n {
            if mask & (1 << i) != 0 {
                subset.append(nums[i])
            }
        }
        result.append(subset)
    }

    return result
}

// MARK: - Tests
let result = subsets([1, 2, 3])
assert(result.count == 8) // 2^3 = 8 subsets

let resultEmpty = subsets([])
assert(resultEmpty == [[]])

let resultSingle = subsets([1])
assert(resultSingle.count == 2) // [] and [1]

let resultIterative = subsetsIterative([1, 2, 3])
assert(resultIterative.count == 8)

print("Subsets: all tests passed!")

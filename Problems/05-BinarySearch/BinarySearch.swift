// MARK: - Binary Search
// Link: https://leetcode.com/problems/binary-search/
// Difficulty: Easy
//
// Given a sorted integer array and a target, return the index of the target.
// If it doesn't exist, return -1. Must be O(log n).

// MARK: - Approach
// Classic binary search: compare with the middle, discard half at each step.
//
// Example: nums = [-1, 0, 3, 5, 9, 12], target = 9
// - left=0, right=5, mid=2 -> nums[2]=3 < 9 -> left=3
// - left=3, right=5, mid=4 -> nums[4]=9 == 9 -> return 4!
//
// Note: use left + (right - left) / 2 instead of (left + right) / 2
// to avoid overflow in languages with bounded integers.

// MARK: - Complexity
// Time: O(log n) - halves the search space at each step
// Space: O(1)

// MARK: - Solution
func search(_ nums: [Int], _ target: Int) -> Int {
    var left = 0
    var right = nums.count - 1

    while left <= right {
        let mid = left + (right - left) / 2

        if nums[mid] == target {
            return mid
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }

    return -1
}

// MARK: - Tests
assert(search([-1, 0, 3, 5, 9, 12], 9) == 4)
assert(search([-1, 0, 3, 5, 9, 12], 2) == -1)
assert(search([5], 5) == 0)
assert(search([5], -5) == -1)

print("Binary Search: all tests passed!")

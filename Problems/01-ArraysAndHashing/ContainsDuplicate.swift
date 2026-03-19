// MARK: - Contains Duplicate
// Link: https://leetcode.com/problems/contains-duplicate/
// Difficulty: Easy
//
// Given an integer array, return true if any value appears more than once.

// MARK: - Approach
// Use a Set to track numbers already seen. Set has O(1) lookup.
// If when inserting the number already exists in the Set, we have a duplicate.
//
// Alternative: we could sort O(n log n) and check neighbors,
// but Set is simpler and faster.

// MARK: - Complexity
// Time: O(n)
// Space: O(n)

// MARK: - Solution
func containsDuplicate(_ nums: [Int]) -> Bool {
    var seen: Set<Int> = []
    for num in nums {
        if seen.contains(num) { return true }
        seen.insert(num)
    }
    return false
}

// Concise version (but traverses the entire array even if a duplicate is found early)
func containsDuplicateOneLiner(_ nums: [Int]) -> Bool {
    Set(nums).count != nums.count
}

// MARK: - Tests
assert(containsDuplicate([1, 2, 3, 1]) == true)
assert(containsDuplicate([1, 2, 3, 4]) == false)
assert(containsDuplicate([1, 1, 1, 3, 3, 4, 3, 2, 4, 2]) == true)

print("Contains Duplicate: all tests passed!")

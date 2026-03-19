// MARK: - Two Sum
// Link: https://leetcode.com/problems/two-sum/
// Difficulty: Easy
//
// Given an integer array and a target, return the indices of the two
// numbers that add up to the target. Each input has exactly one solution.

// MARK: - Approach
// Brute force would be O(n^2) with two loops. But we can use a Dictionary
// (hash map) to store numbers already seen and their indices.
// For each number, we check if the complement (target - num) already exists in the map.
//
// Example: nums = [2, 7, 11, 15], target = 9
// - i=0: num=2, complement=7, map empty -> store {2: 0}
// - i=1: num=7, complement=2, map has 2! -> return [0, 1]

// MARK: - Complexity
// Time: O(n) - single pass through the array
// Space: O(n) - stores up to n elements in the dictionary

// MARK: - Solution
func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    var map: [Int: Int] = [:] // value -> index

    for (i, num) in nums.enumerated() {
        let complement = target - num
        if let j = map[complement] {
            return [j, i]
        }
        map[num] = i
    }

    return [] // never reached per the problem statement
}

// MARK: - Tests
assert(twoSum([2, 7, 11, 15], 9) == [0, 1])
assert(twoSum([3, 2, 4], 6) == [1, 2])
assert(twoSum([3, 3], 6) == [0, 1])

print("Two Sum: all tests passed!")

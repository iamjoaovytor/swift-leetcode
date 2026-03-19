// MARK: - 3Sum
// Link: https://leetcode.com/problems/3sum/
// Difficulty: Medium
//
// Given an integer array, return all triplets [nums[i], nums[j], nums[k]]
// where i != j != k and nums[i] + nums[j] + nums[k] == 0. No duplicates.

// MARK: - Approach
// 1. Sort the array
// 2. For each element, use Two Pointers on the rest of the array
// 3. Skip duplicates to avoid repeated results
//
// Example: [-1, 0, 1, 2, -1, -4]
// Sorted: [-4, -1, -1, 0, 1, 2]
// - i=0, num=-4: left=1, right=5 -> no sum = 0
// - i=1, num=-1: left=2, right=5
//   - -1 + -1 + 2 = 0 -> found! [-1, -1, 2]
//   - -1 + 0 + 1 = 0 -> found! [-1, 0, 1]
// - i=2, num=-1: skip because same as previous

// MARK: - Complexity
// Time: O(n^2) - sort O(n log n) + nested loop O(n^2)
// Space: O(1) excluding the output (sort in-place)

// MARK: - Solution
func threeSum(_ nums: [Int]) -> [[Int]] {
    let sorted = nums.sorted()
    var result: [[Int]] = []

    for i in 0..<sorted.count {
        // Skip duplicates of the first number
        if i > 0 && sorted[i] == sorted[i - 1] { continue }

        // If the smallest number is already positive, no way to sum to zero
        if sorted[i] > 0 { break }

        var left = i + 1
        var right = sorted.count - 1

        while left < right {
            let sum = sorted[i] + sorted[left] + sorted[right]

            if sum == 0 {
                result.append([sorted[i], sorted[left], sorted[right]])
                left += 1
                right -= 1
                // Skip duplicates
                while left < right && sorted[left] == sorted[left - 1] { left += 1 }
                while left < right && sorted[right] == sorted[right + 1] { right -= 1 }
            } else if sum < 0 {
                left += 1   // need a larger sum
            } else {
                right -= 1  // need a smaller sum
            }
        }
    }

    return result
}

// MARK: - Tests
let threeSumResult = threeSum([-1, 0, 1, 2, -1, -4])
assert(Set(threeSumResult.map { $0.sorted() }) == Set([[-1, -1, 2], [-1, 0, 1]]))
assert(threeSum([0, 1, 1]) == [])
assert(threeSum([0, 0, 0]) == [[0, 0, 0]])

print("3Sum: all tests passed!")

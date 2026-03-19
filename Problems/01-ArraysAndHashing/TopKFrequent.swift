// MARK: - Top K Frequent Elements
// Link: https://leetcode.com/problems/top-k-frequent-elements/
// Difficulty: Medium
//
// Given an integer array and an integer k, return the k most frequent elements.

// MARK: - Approach: Bucket Sort
// 1. Count the frequency of each number with a Dictionary
// 2. Create "buckets" where index = frequency
// 3. Traverse buckets from back to front (highest frequency first)
//
// Example: nums = [1,1,1,2,2,3], k = 2
// - Frequency: {1: 3, 2: 2, 3: 1}
// - Buckets: [[], [3], [2], [1], [], [], []]
//              0    1    2    3   4  5  6
// - Back to front: bucket[3]=[1], bucket[2]=[2] -> result [1, 2]

// MARK: - Complexity
// Time: O(n) - bucket sort needs no comparisons
// Space: O(n)

// MARK: - Solution (Bucket Sort)
func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
    // 1. Count frequencies
    var freq: [Int: Int] = [:]
    for num in nums {
        freq[num, default: 0] += 1
    }

    // 2. Create buckets (index = frequency)
    var buckets = Array(repeating: [Int](), count: nums.count + 1)
    for (num, count) in freq {
        buckets[count].append(num)
    }

    // 3. Collect the top k from back to front
    var result: [Int] = []
    for i in stride(from: buckets.count - 1, through: 0, by: -1) {
        for num in buckets[i] {
            result.append(num)
            if result.count == k { return result }
        }
    }

    return result
}

// MARK: - Alternative: using sort (simpler, O(n log n))
func topKFrequentSimple(_ nums: [Int], _ k: Int) -> [Int] {
    var freq: [Int: Int] = [:]
    for num in nums { freq[num, default: 0] += 1 }
    return Array(freq.sorted { $0.value > $1.value }.prefix(k).map(\.key))
}

// MARK: - Tests
let r1 = topKFrequent([1, 1, 1, 2, 2, 3], 2)
assert(Set(r1) == Set([1, 2]))

let r2 = topKFrequent([1], 1)
assert(r2 == [1])

let r3 = topKFrequent([4, 4, 4, 1, 1, 2, 2, 2, 3], 2)
assert(Set(r3) == Set([4, 2]) || Set(r3) == Set([2, 4]))

print("Top K Frequent: all tests passed!")

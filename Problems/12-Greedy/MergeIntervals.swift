// MARK: - Merge Intervals
// Link: https://leetcode.com/problems/merge-intervals/
// Difficulty: Medium
//
// Given an array of intervals [start, end], merge overlapping intervals.

// MARK: - Approach: Greedy with Sort
// 1. Sort by start
// 2. For each interval, if it overlaps with the last in the result, merge
// 3. If no overlap, add as a new interval
//
// Example: [[1,3],[2,6],[8,10],[15,18]]
// Sorted: [[1,3],[2,6],[8,10],[15,18]]
// - [1,3]: result = [[1,3]]
// - [2,6]: 2 <= 3 (overlaps!) -> merge [1,6]. result = [[1,6]]
// - [8,10]: 8 > 6 (no overlap) -> result = [[1,6],[8,10]]
// - [15,18]: 15 > 10 -> result = [[1,6],[8,10],[15,18]]

// MARK: - Complexity
// Time: O(n log n) due to sorting
// Space: O(n) for the result

// MARK: - Solution
func merge(_ intervals: [[Int]]) -> [[Int]] {
    guard !intervals.isEmpty else { return [] }

    let sorted = intervals.sorted { $0[0] < $1[0] }
    var result: [[Int]] = [sorted[0]]

    for interval in sorted.dropFirst() {
        // Overlaps with the last interval in the result?
        if interval[0] <= result[result.count - 1][1] {
            // Merge: expand the end of the last interval
            result[result.count - 1][1] = max(result[result.count - 1][1], interval[1])
        } else {
            // No overlap: add new interval
            result.append(interval)
        }
    }

    return result
}

// MARK: - Tests
assert(merge([[1,3],[2,6],[8,10],[15,18]]) == [[1,6],[8,10],[15,18]])
assert(merge([[1,4],[4,5]]) == [[1,5]])
assert(merge([[1,4],[0,4]]) == [[0,4]])
assert(merge([[1,4],[2,3]]) == [[1,4]]) // [2,3] fully contained in [1,4]
assert(merge([[1,4]]) == [[1,4]])

print("Merge Intervals: all tests passed!")

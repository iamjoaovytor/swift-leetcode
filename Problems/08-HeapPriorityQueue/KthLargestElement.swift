// MARK: - Kth Largest Element in an Array
// Link: https://leetcode.com/problems/kth-largest-element-in-an-array/
// Difficulty: Medium
//
// Given an integer array and an integer k, return the kth largest element.
// Note: it's the kth in sorted order, not the kth distinct.

// MARK: - Approach 1: Min-Heap of size K
// Maintain a min-heap with at most k elements. The top is always
// the kth largest. When the heap has more than k elements, remove the smallest.
//
// Example: nums = [3,2,1,5,6,4], k = 2
// - Insert 3: heap = [3]
// - Insert 2: heap = [2, 3]
// - Insert 1: heap has 3 > k=2, remove min(1): heap = [2, 3]
// - Insert 5: heap has 3 > k=2, remove min(2): heap = [3, 5]
// - Insert 6: remove min(3): heap = [5, 6]
// - Insert 4: remove min(4): heap = [5, 6]
// Top = 5 -> answer!

// MARK: - Min Heap for this problem
struct MinHeap {
    private var elements: [Int] = []

    var count: Int { elements.count }
    var peek: Int? { elements.first }

    mutating func insert(_ val: Int) {
        elements.append(val)
        siftUp(elements.count - 1)
    }

    @discardableResult
    mutating func remove() -> Int? {
        guard !elements.isEmpty else { return nil }
        if elements.count == 1 { return elements.removeLast() }
        let top = elements[0]
        elements[0] = elements.removeLast()
        siftDown(0)
        return top
    }

    private mutating func siftUp(_ index: Int) {
        var child = index
        while child > 0 {
            let parent = (child - 1) / 2
            guard elements[child] < elements[parent] else { break }
            elements.swapAt(child, parent)
            child = parent
        }
    }

    private mutating func siftDown(_ index: Int) {
        var parent = index
        while true {
            var smallest = parent
            let left = 2 * parent + 1, right = 2 * parent + 2
            if left < elements.count && elements[left] < elements[smallest] { smallest = left }
            if right < elements.count && elements[right] < elements[smallest] { smallest = right }
            if smallest == parent { break }
            elements.swapAt(parent, smallest)
            parent = smallest
        }
    }
}

// MARK: - Complexity
// Heap: Time O(n log k), Space O(k)
// Sort: Time O(n log n), Space O(n)

// MARK: - Solution with Heap
func findKthLargest(_ nums: [Int], _ k: Int) -> Int {
    var heap = MinHeap()
    for num in nums {
        heap.insert(num)
        if heap.count > k {
            heap.remove()
        }
    }
    return heap.peek!
}

// MARK: - Simple solution with Sort (for comparison)
func findKthLargestSort(_ nums: [Int], _ k: Int) -> Int {
    nums.sorted(by: >)[k - 1]
}

// MARK: - Tests
assert(findKthLargest([3, 2, 1, 5, 6, 4], 2) == 5)
assert(findKthLargest([3, 2, 3, 1, 2, 4, 5, 5, 6], 4) == 4)
assert(findKthLargest([1], 1) == 1)

print("Kth Largest Element: all tests passed!")

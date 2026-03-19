// MARK: - Heap (Min-Heap / Max-Heap)
// A complete binary tree where the parent is always smaller (min) or larger (max) than its children.
// Implemented as an array: for index i, children at 2i+1 and 2i+2, parent at (i-1)/2.
//
// When to use:
// - "K largest/smallest" elements
// - Median of a stream
// - Merge K sorted lists
// - Dijkstra (shortest path)
//
// Swift has no built-in Heap (unlike Python's heapq).
// You need to implement one or use Apple's Collections library.

// MARK: - Implementation

struct Heap<T: Comparable> {
    private var elements: [T] = []
    private let comparator: (T, T) -> Bool

    // Min-heap: { $0 < $1 }, Max-heap: { $0 > $1 }
    init(comparator: @escaping (T, T) -> Bool) {
        self.comparator = comparator
    }

    // Build a heap from an array - O(n)
    // Uses Floyd's algorithm: sift down from the last parent to the root
    init(from array: [T], comparator: @escaping (T, T) -> Bool) {
        self.comparator = comparator
        self.elements = array
        if !elements.isEmpty {
            for i in stride(from: (elements.count / 2) - 1, through: 0, by: -1) {
                siftDown(from: i)
            }
        }
    }

    static func minHeap() -> Heap<T> { Heap { $0 < $1 } }
    static func maxHeap() -> Heap<T> { Heap { $0 > $1 } }
    static func minHeap(from array: [T]) -> Heap<T> { Heap(from: array) { $0 < $1 } }
    static func maxHeap(from array: [T]) -> Heap<T> { Heap(from: array) { $0 > $1 } }

    var count: Int { elements.count }
    var isEmpty: Bool { elements.isEmpty }
    var peek: T? { elements.first }

    // Insert an element - O(log n)
    // Append to the end and sift up to the correct position
    mutating func insert(_ val: T) {
        elements.append(val)
        siftUp(from: elements.count - 1)
    }

    // Remove the top (min or max) - O(log n)
    // Swap top with last, remove, and sift down the new top
    @discardableResult
    mutating func remove() -> T? {
        guard !elements.isEmpty else { return nil }
        if elements.count == 1 { return elements.removeLast() }
        let top = elements[0]
        elements[0] = elements.removeLast()
        siftDown(from: 0)
        return top
    }

    // Sift up the element to the correct position
    private mutating func siftUp(from index: Int) {
        var child = index
        var parent = (child - 1) / 2
        while child > 0 && comparator(elements[child], elements[parent]) {
            elements.swapAt(child, parent)
            child = parent
            parent = (child - 1) / 2
        }
    }

    // Sift down the element to the correct position
    private mutating func siftDown(from index: Int) {
        var parent = index
        while true {
            let left = 2 * parent + 1
            let right = 2 * parent + 2
            var candidate = parent

            if left < elements.count && comparator(elements[left], elements[candidate]) {
                candidate = left
            }
            if right < elements.count && comparator(elements[right], elements[candidate]) {
                candidate = right
            }
            if candidate == parent { return }
            elements.swapAt(parent, candidate)
            parent = candidate
        }
    }
}

// MARK: - Complexity
// | Operation | Time     | Space |
// |-----------|----------|-------|
// | insert    | O(log n) | O(1)  |
// | remove    | O(log n) | O(1)  |
// | peek      | O(1)     | O(1)  |
// | build     | O(n)     | O(n)  |

// MARK: - Tests

// Min-Heap
var minHeap = Heap<Int>.minHeap()
for val in [5, 3, 8, 1, 4] {
    minHeap.insert(val)
}
assert(minHeap.peek == 1)
assert(minHeap.remove() == 1)
assert(minHeap.remove() == 3)
assert(minHeap.remove() == 4)

// Max-Heap
var maxHeap = Heap<Int>.maxHeap()
for val in [5, 3, 8, 1, 4] {
    maxHeap.insert(val)
}
assert(maxHeap.peek == 8)
assert(maxHeap.remove() == 8)
assert(maxHeap.remove() == 5)

// Build heap from array - O(n) via Floyd's algorithm
var builtHeap = Heap<Int>.minHeap(from: [5, 3, 8, 1, 4])
assert(builtHeap.peek == 1)
assert(builtHeap.remove() == 1)
assert(builtHeap.remove() == 3)

var builtMaxHeap = Heap<Int>.maxHeap(from: [5, 3, 8, 1, 4])
assert(builtMaxHeap.peek == 8)

print("Heap: all tests passed!")

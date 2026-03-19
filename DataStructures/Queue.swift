// MARK: - Queue
// FIFO (First In, First Out) structure - the first to enter is the first to leave.
// Think of a bank queue: whoever arrives first gets served first.
//
// When to use:
// - BFS (breadth-first search)
// - Processing in arrival order
// - Sliding window

// MARK: - Implementation (two-array trick)
// Uses two internal arrays. When the outbox empties,
// reverse the inbox and use it as outbox. This gives O(1) amortized dequeue.

struct Queue<T> {
    private var inbox: [T] = []   // where new elements enter
    private var outbox: [T] = []  // where elements exit (reversed)

    mutating func enqueue(_ val: T) {
        inbox.append(val)
    }

    @discardableResult
    mutating func dequeue() -> T? {
        if outbox.isEmpty {
            outbox = inbox.reversed()
            inbox.removeAll()
        }
        return outbox.popLast()
    }

    var peek: T? {
        mutating get {
            if outbox.isEmpty {
                outbox = inbox.reversed()
                inbox.removeAll()
            }
            return outbox.last
        }
    }

    var isEmpty: Bool { inbox.isEmpty && outbox.isEmpty }
    var count: Int { inbox.count + outbox.count }
}

// MARK: - Complexity
// | Operation | Time       | Space |
// |-----------|------------|-------|
// | enqueue   | O(1) amort | O(1)  |
// | dequeue   | O(1) amort | O(1)  |
// | peek      | O(1) amort | O(1)  |

// MARK: - Tests
var queue = Queue<Int>()
queue.enqueue(1)
queue.enqueue(2)
queue.enqueue(3)

assert(queue.dequeue() == 1) // FIFO: first in, first out
assert(queue.dequeue() == 2)
assert(queue.count == 1)
assert(queue.dequeue() == 3)
assert(queue.isEmpty == true)

print("Queue: all tests passed!")

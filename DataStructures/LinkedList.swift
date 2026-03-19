// MARK: - Linked List
// A sequence of nodes where each node points to the next.
// Unlike Array, it has no O(1) index access, but insertion/removal at the head is O(1).
//
// When to use:
// - Frequent insertion/removal at the head
// - No need for random access
// - Queues and stacks can be implemented with linked lists

// MARK: - Implementation

class ListNode<T> {
    var val: T
    var next: ListNode?

    init(_ val: T, next: ListNode? = nil) {
        self.val = val
        self.next = next
    }
}

// Note: LinkedList is a struct but wraps ListNode (a class).
// Copying a LinkedList shares the underlying nodes (reference semantics).
// For LeetCode purposes this is fine, but be aware in production code.
struct LinkedList<T> {
    var head: ListNode<T>?

    // Insert at the head - O(1)
    mutating func prepend(_ val: T) {
        head = ListNode(val, next: head)
    }

    // Insert at the tail - O(n) because it must traverse to the end
    mutating func append(_ val: T) {
        guard let head = head else {
            self.head = ListNode(val)
            return
        }
        var current = head
        while let next = current.next {
            current = next
        }
        current.next = ListNode(val)
    }

    // Remove the first element - O(1)
    @discardableResult
    mutating func removeFirst() -> T? {
        let val = head?.val
        head = head?.next
        return val
    }

    // Search for a value - O(n)
    func contains(_ val: T) -> Bool where T: Equatable {
        var current = head
        while let node = current {
            if node.val == val { return true }
            current = node.next
        }
        return false
    }

    // Count elements - O(n)
    var count: Int {
        var count = 0
        var current = head
        while current != nil {
            count += 1
            current = current?.next
        }
        return count
    }

    // Convert to array (useful for tests)
    func toArray() -> [T] {
        var result: [T] = []
        var current = head
        while let node = current {
            result.append(node.val)
            current = node.next
        }
        return result
    }
}

// MARK: - Complexity
// | Operation     | Time | Space |
// |---------------|------|-------|
// | prepend       | O(1) | O(1)  |
// | append        | O(n) | O(1)  |
// | removeFirst   | O(1) | O(1)  |
// | contains      | O(n) | O(1)  |
// | count         | O(n) | O(1)  |

// MARK: - Tests
var list = LinkedList<Int>()
list.append(1)
list.append(2)
list.append(3)
assert(list.toArray() == [1, 2, 3])

list.prepend(0)
assert(list.toArray() == [0, 1, 2, 3])

assert(list.removeFirst() == 0)
assert(list.toArray() == [1, 2, 3])

assert(list.contains(2) == true)
assert(list.contains(5) == false)
assert(list.count == 3)

print("LinkedList: all tests passed!")

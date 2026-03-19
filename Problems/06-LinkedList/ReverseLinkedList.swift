// MARK: - Reverse Linked List
// Link: https://leetcode.com/problems/reverse-linked-list/
// Difficulty: Easy
//
// Given the head of a singly linked list, reverse the list and return the new head.

// MARK: - Approach (iterative)
// Maintain three pointers: prev, current, next.
// For each node, point next to the previous node (reversing the direction).
//
// Example: 1 -> 2 -> 3 -> nil
// - prev=nil, curr=1: 1.next = nil,    prev=1, curr=2    | nil <- 1   2 -> 3
// - prev=1,   curr=2: 2.next = 1,      prev=2, curr=3    | nil <- 1 <- 2   3
// - prev=2,   curr=3: 3.next = 2,      prev=3, curr=nil  | nil <- 1 <- 2 <- 3
// Result: 3 -> 2 -> 1 -> nil

// MARK: - Node
class ListNode {
    var val: Int
    var next: ListNode?
    init(_ val: Int, _ next: ListNode? = nil) {
        self.val = val
        self.next = next
    }
}

// MARK: - Complexity
// Time: O(n)
// Space: O(1) iterative, O(n) recursive

// MARK: - Iterative solution
func reverseList(_ head: ListNode?) -> ListNode? {
    var prev: ListNode? = nil
    var current = head

    while let curr = current {
        let next = curr.next  // save next
        curr.next = prev      // reverse the pointer
        prev = curr           // advance prev
        current = next        // advance current
    }

    return prev
}

// MARK: - Recursive solution
// The idea: reverse the rest of the list and make the next node point back to me.
func reverseListRecursive(_ head: ListNode?) -> ListNode? {
    // Base case: empty list or single node
    guard let head = head, let next = head.next else { return head }

    let newHead = reverseListRecursive(next)
    next.next = head   // next node points back to me
    head.next = nil    // I point to nil (I'm the new tail)
    return newHead
}

// MARK: - Test helpers
func toArray(_ head: ListNode?) -> [Int] {
    var result: [Int] = []
    var current = head
    while let node = current {
        result.append(node.val)
        current = node.next
    }
    return result
}

func fromArray(_ arr: [Int]) -> ListNode? {
    let dummy = ListNode(0)
    var current = dummy
    for val in arr {
        current.next = ListNode(val)
        current = current.next!
    }
    return dummy.next
}

// MARK: - Tests
let list1 = fromArray([1, 2, 3, 4, 5])
assert(toArray(reverseList(list1)) == [5, 4, 3, 2, 1])

let list2 = fromArray([1, 2])
assert(toArray(reverseListRecursive(list2)) == [2, 1])

assert(reverseList(nil) == nil)

print("Reverse Linked List: all tests passed!")

// MARK: - Linked List Cycle
// Link: https://leetcode.com/problems/linked-list-cycle/
// Difficulty: Easy
//
// Given the head of a linked list, determine if the list has a cycle.
// A cycle exists if a node can be reached again by following next.

// MARK: - Approach: Floyd's Cycle Detection (Tortoise and Hare)
// Uses two pointers: slow (moves 1 step) and fast (moves 2 steps).
// If there's a cycle, fast eventually catches slow inside the cycle.
// If there's no cycle, fast reaches nil.
//
// Why does it work? Inside the cycle, fast approaches slow
// by 1 step per iteration (distance decreases by 1 each step).
//
// Example with cycle:
// 1 -> 2 -> 3 -> 4
//           ^    |
//           |____|
// slow: 1, 2, 3, 4, 3
// fast: 1, 3, 3! -> found (slow == fast at node 3)

// MARK: - Node
class ListNode {
    var val: Int
    var next: ListNode?
    init(_ val: Int) { self.val = val }
}

// MARK: - Complexity
// Time: O(n) - fast traverses at most 2 loops of the cycle
// Space: O(1) - just two pointers!
// (Alternative with Set would be O(n) space)

// MARK: - Solution
func hasCycle(_ head: ListNode?) -> Bool {
    var slow = head
    var fast = head

    while fast != nil && fast?.next != nil {
        slow = slow?.next          // 1 step
        fast = fast?.next?.next    // 2 steps

        if slow === fast {         // === compares reference (identity)
            return true
        }
    }

    return false
}

// MARK: - Tests
// List with cycle: 1 -> 2 -> 3 -> 4 -> 2 (back to 2)
let n1 = ListNode(1)
let n2 = ListNode(2)
let n3 = ListNode(3)
let n4 = ListNode(4)
n1.next = n2; n2.next = n3; n3.next = n4; n4.next = n2
assert(hasCycle(n1) == true)

// List without cycle: 1 -> 2 -> 3
let a1 = ListNode(1)
let a2 = ListNode(2)
let a3 = ListNode(3)
a1.next = a2; a2.next = a3
assert(hasCycle(a1) == false)

// Empty list
assert(hasCycle(nil) == false)

print("Linked List Cycle: all tests passed!")

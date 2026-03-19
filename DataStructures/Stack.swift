// MARK: - Stack
// LIFO (Last In, First Out) structure - the last to enter is the first to leave.
// Think of a stack of plates: you place and remove from the top.
//
// When to use:
// - Balanced parentheses, math expressions
// - DFS (depth-first search)
// - Undo/Redo
// - Monotonic stack for "next greater/smaller element"

// MARK: - Implementation

struct Stack<T> {
    private var elements: [T] = []

    // Push to the top - O(1) amortized
    mutating func push(_ val: T) {
        elements.append(val)
    }

    // Pop from the top - O(1)
    @discardableResult
    mutating func pop() -> T? {
        elements.popLast()
    }

    // Peek at the top without removing - O(1)
    var peek: T? {
        elements.last
    }

    var isEmpty: Bool {
        elements.isEmpty
    }

    var count: Int {
        elements.count
    }
}

// MARK: - Complexity
// | Operation | Time       | Space |
// |-----------|------------|-------|
// | push      | O(1) amort | O(1)  |
// | pop       | O(1)       | O(1)  |
// | peek      | O(1)       | O(1)  |

// MARK: - Tests
var stack = Stack<Int>()
stack.push(1)
stack.push(2)
stack.push(3)

assert(stack.peek == 3)
assert(stack.pop() == 3)
assert(stack.pop() == 2)
assert(stack.count == 1)
assert(stack.isEmpty == false)
assert(stack.pop() == 1)
assert(stack.isEmpty == true)

print("Stack: all tests passed!")

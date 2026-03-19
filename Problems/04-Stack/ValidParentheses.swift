// MARK: - Valid Parentheses
// Link: https://leetcode.com/problems/valid-parentheses/
// Difficulty: Easy
//
// Given a string containing only '(', ')', '{', '}', '[' and ']',
// determine if the string is valid. Each opening must have a matching closing.

// MARK: - Approach
// Use a Stack. For each character:
// - If it's an opening: push
// - If it's a closing: pop and verify it matches
// At the end, the stack must be empty.
//
// Example: "({[]})"
// - '(' -> push -> stack: ['(']
// - '{' -> push -> stack: ['(', '{']
// - '[' -> push -> stack: ['(', '{', '[']
// - ']' -> pop '[', match! -> stack: ['(', '{']
// - '}' -> pop '{', match! -> stack: ['(']
// - ')' -> pop '(', match! -> stack: []
// Stack empty -> valid!

// MARK: - Complexity
// Time: O(n)
// Space: O(n)

// MARK: - Solution
func isValid(_ s: String) -> Bool {
    var stack: [Character] = []
    let matching: [Character: Character] = [")": "(", "]": "[", "}": "{"]

    for char in s {
        if let expected = matching[char] {
            // It's a closing: check if the top of the stack is the matching opening
            guard stack.last == expected else { return false }
            stack.removeLast()
        } else {
            // It's an opening: push
            stack.append(char)
        }
    }

    return stack.isEmpty
}

// MARK: - Tests
assert(isValid("()") == true)
assert(isValid("()[]{}") == true)
assert(isValid("(]") == false)
assert(isValid("([)]") == false)
assert(isValid("{[]}") == true)
assert(isValid("]") == false)

print("Valid Parentheses: all tests passed!")

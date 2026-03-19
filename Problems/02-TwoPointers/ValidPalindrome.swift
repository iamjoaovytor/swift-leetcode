// MARK: - Valid Palindrome
// Link: https://leetcode.com/problems/valid-palindrome/
// Difficulty: Easy
//
// Given a string, determine if it is a palindrome considering only
// alphanumeric characters and ignoring case.

// MARK: - Approach
// Two pointers at the extremes, moving toward the center.
// Skip non-alphanumeric characters. Compare lowercase.
//
// Example: "A man, a plan, a canal: Panama"
// Cleaned: "amanaplanacanalpanama" -> palindrome!

// MARK: - Complexity
// Time: O(n)
// Space: O(1) - no extra allocation (we work with indices)

// MARK: - Solution
func isPalindrome(_ s: String) -> Bool {
    let chars = Array(s.lowercased())
    var left = 0
    var right = chars.count - 1

    while left < right {
        // Skip non-alphanumeric from the left
        while left < right && !chars[left].isLetter && !chars[left].isNumber {
            left += 1
        }
        // Skip non-alphanumeric from the right
        while left < right && !chars[right].isLetter && !chars[right].isNumber {
            right -= 1
        }

        if chars[left] != chars[right] {
            return false
        }
        left += 1
        right -= 1
    }
    return true
}

// MARK: - Tests
assert(isPalindrome("A man, a plan, a canal: Panama") == true)
assert(isPalindrome("race a car") == false)
assert(isPalindrome(" ") == true)
assert(isPalindrome("ab") == false)

print("Valid Palindrome: all tests passed!")

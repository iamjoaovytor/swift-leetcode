// MARK: - Longest Substring Without Repeating Characters
// Link: https://leetcode.com/problems/longest-substring-without-repeating-characters/
// Difficulty: Medium
//
// Given a string, find the length of the longest substring without repeating characters.

// MARK: - Approach: Sliding Window
// Maintain a window [left, right] that only contains unique characters.
// A Set tracks what's in the window. When we find a duplicate,
// shrink the window from the left until the duplicate is removed.
//
// Example: "abcabcbb"
// - [a]bcabcbb       -> size 1
// - [ab]cabcbb       -> size 2
// - [abc]abcbb       -> size 3
// - a[bca]bcbb       -> 'a' repeated, remove 'a' from left -> size 3
// - ab[cab]cbb       -> 'b' repeated, remove 'b' -> size 3
// - abc[abc]bb       -> 'c' repeated, remove 'c' -> size 3
// - ...result = 3

// MARK: - Complexity
// Time: O(n) - each character enters and exits the window at most once
// Space: O(min(n, m)) where m = alphabet size

// MARK: - Solution
func lengthOfLongestSubstring(_ s: String) -> Int {
    let chars = Array(s)
    var windowSet: Set<Character> = []
    var left = 0
    var maxLength = 0

    for right in 0..<chars.count {
        // Shrink the window while there's a duplicate
        while windowSet.contains(chars[right]) {
            windowSet.remove(chars[left])
            left += 1
        }

        windowSet.insert(chars[right])
        maxLength = max(maxLength, right - left + 1)
    }

    return maxLength
}

// MARK: - Optimized solution with Dictionary
// Instead of removing one by one, jump directly past the duplicate
func lengthOfLongestSubstringOptimal(_ s: String) -> Int {
    let chars = Array(s)
    var lastIndex: [Character: Int] = [:]
    var left = 0
    var maxLength = 0

    for right in 0..<chars.count {
        if let prevIndex = lastIndex[chars[right]], prevIndex >= left {
            left = prevIndex + 1
        }
        lastIndex[chars[right]] = right
        maxLength = max(maxLength, right - left + 1)
    }

    return maxLength
}

// MARK: - Tests
assert(lengthOfLongestSubstring("abcabcbb") == 3)  // "abc"
assert(lengthOfLongestSubstring("bbbbb") == 1)      // "b"
assert(lengthOfLongestSubstring("pwwkew") == 3)     // "wke"
assert(lengthOfLongestSubstring("") == 0)
assert(lengthOfLongestSubstring(" ") == 1)

print("Longest Substring Without Repeating: all tests passed!")

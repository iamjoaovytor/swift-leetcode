// MARK: - Group Anagrams
// Link: https://leetcode.com/problems/group-anagrams/
// Difficulty: Medium
//
// Given an array of strings, group the anagrams together.
// Anagram = same letters in different order ("eat" and "tea").

// MARK: - Approach
// Anagrams have the same letters. If we sort the letters, anagrams become
// the same string. We use that sorted string as a Dictionary key.
//
// Example: ["eat","tea","tan","ate","nat","bat"]
// - "eat" sorted = "aet" -> group "aet": ["eat"]
// - "tea" sorted = "aet" -> group "aet": ["eat", "tea"]
// - "tan" sorted = "ant" -> group "ant": ["tan"]
// - etc.

// MARK: - Complexity
// Time: O(n * k log k) where n = number of strings, k = max string length
// Space: O(n * k)

// MARK: - Solution
func groupAnagrams(_ strs: [String]) -> [[String]] {
    var groups: [String: [String]] = [:]

    for str in strs {
        let key = String(str.sorted()) // sort the letters
        groups[key, default: []].append(str)
    }

    return Array(groups.values)
}

// MARK: - Alternative: O(n * k) using letter count as key
// Instead of sorting, count the frequency of each letter.
func groupAnagramsOptimal(_ strs: [String]) -> [[String]] {
    var groups: [[Int]: [String]] = [:]

    for str in strs {
        var count = Array(repeating: 0, count: 26)
        for char in str.unicodeScalars {
            count[Int(char.value - Unicode.Scalar("a").value)] += 1
        }
        groups[count, default: []].append(str)
    }

    return Array(groups.values)
}

// MARK: - Tests
let result = groupAnagrams(["eat", "tea", "tan", "ate", "nat", "bat"])
// Should have 3 groups: [eat,tea,ate], [tan,nat], [bat]
assert(result.count == 3)
// Verify each group contains the right elements (order-independent)
let groupSets = Set(result.map { Set($0) })
assert(groupSets.contains(Set(["eat", "tea", "ate"])))
assert(groupSets.contains(Set(["tan", "nat"])))
assert(groupSets.contains(Set(["bat"])))

let resultEmpty = groupAnagrams([""])
assert(resultEmpty == [[""]])

let resultSingle = groupAnagrams(["a"])
assert(resultSingle == [["a"]])

print("Group Anagrams: all tests passed!")

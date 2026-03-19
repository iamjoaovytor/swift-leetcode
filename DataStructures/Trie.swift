// MARK: - Trie (Prefix Tree)
// A specialized structure for prefix-based string searches.
// Each node represents a character, and paths from root to a marked node form words.
//
// When to use:
// - Autocomplete / search suggestions
// - Spell checker
// - Efficient prefix search
// - Word search problems on LeetCode

// MARK: - Implementation

class TrieNode {
    var children: [Character: TrieNode] = [:]
    var isEndOfWord = false
}

struct Trie {
    private let root = TrieNode()

    // Insert a word - O(m) where m = word length
    func insert(_ word: String) {
        var current = root
        for char in word {
            if current.children[char] == nil {
                current.children[char] = TrieNode()
            }
            current = current.children[char]!
        }
        current.isEndOfWord = true
    }

    // Search for an exact word - O(m)
    func search(_ word: String) -> Bool {
        guard let node = findNode(word) else { return false }
        return node.isEndOfWord
    }

    // Check if any word starts with the prefix - O(m)
    func startsWith(_ prefix: String) -> Bool {
        findNode(prefix) != nil
    }

    // Navigate to the node corresponding to the prefix
    private func findNode(_ prefix: String) -> TrieNode? {
        var current = root
        for char in prefix {
            guard let next = current.children[char] else { return nil }
            current = next
        }
        return current
    }
}

// MARK: - Complexity
// | Operation  | Time | Space |
// |------------|------|-------|
// | insert     | O(m) | O(m)  |
// | search     | O(m) | O(1)  |
// | startsWith | O(m) | O(1)  |
// m = string length

// MARK: - Tests
let trie = Trie()
trie.insert("apple")
trie.insert("app")
trie.insert("banana")

assert(trie.search("apple") == true)
assert(trie.search("app") == true)
assert(trie.search("ap") == false)      // "ap" was not inserted as a word
assert(trie.startsWith("ap") == true)    // but it exists as a prefix
assert(trie.startsWith("ban") == true)
assert(trie.startsWith("cat") == false)

print("Trie: all tests passed!")

// MARK: - Trie (Arvore de Prefixos)
// Estrutura especializada para buscas por prefixo em strings.
// Cada no representa um caractere, e caminhos da raiz ate um no marcado formam palavras.
//
// Quando usar:
// - Autocomplete / sugestoes de busca
// - Spell checker
// - Busca por prefixo eficiente
// - Problemas de word search no LeetCode

// MARK: - Implementacao

class TrieNode {
    var children: [Character: TrieNode] = [:]
    var isEndOfWord = false
}

struct Trie {
    private let root = TrieNode()

    // Insere uma palavra - O(m) onde m = comprimento da palavra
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

    // Busca uma palavra exata - O(m)
    func search(_ word: String) -> Bool {
        guard let node = findNode(word) else { return false }
        return node.isEndOfWord
    }

    // Verifica se alguma palavra comeca com o prefixo - O(m)
    func startsWith(_ prefix: String) -> Bool {
        findNode(prefix) != nil
    }

    // Navega ate o no correspondente ao prefixo
    private func findNode(_ prefix: String) -> TrieNode? {
        var current = root
        for char in prefix {
            guard let next = current.children[char] else { return nil }
            current = next
        }
        return current
    }
}

// MARK: - Complexidade
// | Operacao   | Tempo | Espaco |
// |------------|-------|--------|
// | insert     | O(m)  | O(m)   |
// | search     | O(m)  | O(1)   |
// | startsWith | O(m)  | O(1)   |
// m = comprimento da string

// MARK: - Testes
let trie = Trie()
trie.insert("apple")
trie.insert("app")
trie.insert("banana")

assert(trie.search("apple") == true)
assert(trie.search("app") == true)
assert(trie.search("ap") == false)      // "ap" nao foi inserido como palavra
assert(trie.startsWith("ap") == true)    // mas existe como prefixo
assert(trie.startsWith("ban") == true)
assert(trie.startsWith("cat") == false)

print("Trie: todos os testes passaram!")

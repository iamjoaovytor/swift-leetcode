// MARK: - Longest Substring Without Repeating Characters
// Link: https://leetcode.com/problems/longest-substring-without-repeating-characters/
// Dificuldade: Medium
//
// Dada uma string, encontre o comprimento da maior substring sem caracteres repetidos.

// MARK: - Abordagem: Sliding Window
// Mantemos uma janela [left, right] que so contem caracteres unicos.
// Um Set rastreia o que esta na janela. Quando encontramos um duplicado,
// contraimos a janela pela esquerda ate remover o duplicado.
//
// Exemplo: "abcabcbb"
// - [a]bcabcbb       -> tamanho 1
// - [ab]cabcbb       -> tamanho 2
// - [abc]abcbb       -> tamanho 3
// - a[bca]bcbb       -> 'a' repetiu, remove 'a' da esquerda -> tamanho 3
// - ab[cab]cbb       -> 'b' repetiu, remove 'b' -> tamanho 3
// - abc[abc]bb       -> 'c' repetiu, remove 'c' -> tamanho 3
// - ...resultado = 3

// MARK: - Complexidade
// Tempo: O(n) - cada caractere entra e sai da janela no maximo uma vez
// Espaco: O(min(n, m)) onde m = tamanho do alfabeto

// MARK: - Solucao
func lengthOfLongestSubstring(_ s: String) -> Int {
    let chars = Array(s)
    var windowSet: Set<Character> = []
    var left = 0
    var maxLength = 0

    for right in 0..<chars.count {
        // Contrai a janela enquanto houver duplicado
        while windowSet.contains(chars[right]) {
            windowSet.remove(chars[left])
            left += 1
        }

        windowSet.insert(chars[right])
        maxLength = max(maxLength, right - left + 1)
    }

    return maxLength
}

// MARK: - Solucao otimizada com Dictionary
// Em vez de remover um por um, pula direto para a posicao apos o duplicado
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

// MARK: - Testes
assert(lengthOfLongestSubstring("abcabcbb") == 3)  // "abc"
assert(lengthOfLongestSubstring("bbbbb") == 1)      // "b"
assert(lengthOfLongestSubstring("pwwkew") == 3)     // "wke"
assert(lengthOfLongestSubstring("") == 0)
assert(lengthOfLongestSubstring(" ") == 1)

print("Longest Substring Without Repeating: todos os testes passaram!")

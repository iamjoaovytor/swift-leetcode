// MARK: - Valid Palindrome
// Link: https://leetcode.com/problems/valid-palindrome/
// Dificuldade: Easy
//
// Dada uma string, determine se e um palindromo considerando apenas
// caracteres alfanumericos e ignorando maiusculas/minusculas.

// MARK: - Abordagem
// Dois ponteiros nas extremidades, movendo em direcao ao centro.
// Pula caracteres nao-alfanumericos. Compara lowercase.
//
// Exemplo: "A man, a plan, a canal: Panama"
// Limpo: "amanaplanacanalpanama" -> palindromo!

// MARK: - Complexidade
// Tempo: O(n)
// Espaco: O(1) - sem alocacao extra (trabalhamos com indices)

// MARK: - Solucao
func isPalindrome(_ s: String) -> Bool {
    let chars = Array(s.lowercased())
    var left = 0
    var right = chars.count - 1

    while left < right {
        // Pula nao-alfanumericos pela esquerda
        while left < right && !chars[left].isLetter && !chars[left].isNumber {
            left += 1
        }
        // Pula nao-alfanumericos pela direita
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

// MARK: - Testes
assert(isPalindrome("A man, a plan, a canal: Panama") == true)
assert(isPalindrome("race a car") == false)
assert(isPalindrome(" ") == true)
assert(isPalindrome("ab") == false)

print("Valid Palindrome: todos os testes passaram!")

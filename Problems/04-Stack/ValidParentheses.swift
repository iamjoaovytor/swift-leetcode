// MARK: - Valid Parentheses
// Link: https://leetcode.com/problems/valid-parentheses/
// Dificuldade: Easy
//
// Dada uma string contendo apenas '(', ')', '{', '}', '[' e ']',
// determine se a string e valida. Cada abertura deve ter um fechamento correspondente.

// MARK: - Abordagem
// Usa uma Stack. Para cada caractere:
// - Se e abertura: empilha
// - Se e fechamento: desempilha e verifica se corresponde
// No final, a pilha deve estar vazia.
//
// Exemplo: "({[]})"
// - '(' -> push -> stack: ['(']
// - '{' -> push -> stack: ['(', '{']
// - '[' -> push -> stack: ['(', '{', '[']
// - ']' -> pop '[', match! -> stack: ['(', '{']
// - '}' -> pop '{', match! -> stack: ['(']
// - ')' -> pop '(', match! -> stack: []
// Stack vazia -> valido!

// MARK: - Complexidade
// Tempo: O(n)
// Espaco: O(n)

// MARK: - Solucao
func isValid(_ s: String) -> Bool {
    var stack: [Character] = []
    let matching: [Character: Character] = [")": "(", "]": "[", "}": "{"]

    for char in s {
        if let expected = matching[char] {
            // E um fechamento: verifica se o topo da pilha e a abertura correspondente
            guard stack.last == expected else { return false }
            stack.removeLast()
        } else {
            // E uma abertura: empilha
            stack.append(char)
        }
    }

    return stack.isEmpty
}

// MARK: - Testes
assert(isValid("()") == true)
assert(isValid("()[]{}") == true)
assert(isValid("(]") == false)
assert(isValid("([)]") == false)
assert(isValid("{[]}") == true)
assert(isValid("]") == false)

print("Valid Parentheses: todos os testes passaram!")

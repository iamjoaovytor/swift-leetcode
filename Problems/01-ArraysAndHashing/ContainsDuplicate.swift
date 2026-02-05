// MARK: - Contains Duplicate
// Link: https://leetcode.com/problems/contains-duplicate/
// Dificuldade: Easy
//
// Dado um array de inteiros, retorne true se algum valor aparece mais de uma vez.

// MARK: - Abordagem
// Usar um Set para rastrear numeros ja vistos. Set tem lookup O(1).
// Se ao inserir o numero ja existe no Set, temos duplicado.
//
// Alternativa: poderiamos ordenar O(n log n) e checar vizinhos,
// mas Set e mais simples e mais rapido.

// MARK: - Complexidade
// Tempo: O(n)
// Espaco: O(n)

// MARK: - Solucao
func containsDuplicate(_ nums: [Int]) -> Bool {
    var seen: Set<Int> = []
    for num in nums {
        if seen.contains(num) { return true }
        seen.insert(num)
    }
    return false
}

// Versao concisa (mas percorre todo o array mesmo se encontrar duplicado cedo)
func containsDuplicateOneLiner(_ nums: [Int]) -> Bool {
    Set(nums).count != nums.count
}

// MARK: - Testes
assert(containsDuplicate([1, 2, 3, 1]) == true)
assert(containsDuplicate([1, 2, 3, 4]) == false)
assert(containsDuplicate([1, 1, 1, 3, 3, 4, 3, 2, 4, 2]) == true)

print("Contains Duplicate: todos os testes passaram!")

// MARK: - Two Sum
// Link: https://leetcode.com/problems/two-sum/
// Dificuldade: Easy
//
// Dado um array de inteiros e um target, retorne os indices dos dois
// numeros que somam ao target. Cada input tem exatamente uma solucao.

// MARK: - Abordagem
// Forca bruta seria O(n^2) com dois loops. Mas podemos usar um Dictionary
// (hash map) para guardar os numeros ja vistos e seus indices.
// Para cada numero, verificamos se o complemento (target - num) ja existe no map.
//
// Exemplo: nums = [2, 7, 11, 15], target = 9
// - i=0: num=2, complemento=7, map vazio -> guarda {2: 0}
// - i=1: num=7, complemento=2, map tem 2! -> retorna [0, 1]

// MARK: - Complexidade
// Tempo: O(n) - um passo pelo array
// Espaco: O(n) - armazena ate n elementos no dictionary

// MARK: - Solucao
func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    var map: [Int: Int] = [:] // valor -> indice

    for (i, num) in nums.enumerated() {
        let complement = target - num
        if let j = map[complement] {
            return [j, i]
        }
        map[num] = i
    }

    return [] // nunca alcancado segundo o enunciado
}

// MARK: - Testes
assert(twoSum([2, 7, 11, 15], 9) == [0, 1])
assert(twoSum([3, 2, 4], 6) == [1, 2])
assert(twoSum([3, 3], 6) == [0, 1])

print("Two Sum: todos os testes passaram!")

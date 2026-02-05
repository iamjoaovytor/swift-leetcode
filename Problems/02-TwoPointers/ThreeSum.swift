// MARK: - 3Sum
// Link: https://leetcode.com/problems/3sum/
// Dificuldade: Medium
//
// Dado um array de inteiros, retorne todas as tripletas [nums[i], nums[j], nums[k]]
// onde i != j != k e nums[i] + nums[j] + nums[k] == 0. Sem duplicatas.

// MARK: - Abordagem
// 1. Ordena o array
// 2. Para cada elemento, usa Two Pointers no resto do array
// 3. Pula duplicados para evitar resultados repetidos
//
// Exemplo: [-1, 0, 1, 2, -1, -4]
// Ordenado: [-4, -1, -1, 0, 1, 2]
// - i=0, num=-4: left=1, right=5 -> nenhuma soma = 0
// - i=1, num=-1: left=2, right=5
//   - -1 + -1 + 2 = 0 -> encontrou! [-1, -1, 2]
//   - -1 + 0 + 1 = 0 -> encontrou! [-1, 0, 1]
// - i=2, num=-1: pula porque igual ao anterior

// MARK: - Complexidade
// Tempo: O(n^2) - sort O(n log n) + loop aninhado O(n^2)
// Espaco: O(1) excluindo o output (sort in-place)

// MARK: - Solucao
func threeSum(_ nums: [Int]) -> [[Int]] {
    let sorted = nums.sorted()
    var result: [[Int]] = []

    for i in 0..<sorted.count {
        // Pula duplicados do primeiro numero
        if i > 0 && sorted[i] == sorted[i - 1] { continue }

        // Se o menor numero ja e positivo, nao tem como somar zero
        if sorted[i] > 0 { break }

        var left = i + 1
        var right = sorted.count - 1

        while left < right {
            let sum = sorted[i] + sorted[left] + sorted[right]

            if sum == 0 {
                result.append([sorted[i], sorted[left], sorted[right]])
                left += 1
                right -= 1
                // Pula duplicados
                while left < right && sorted[left] == sorted[left - 1] { left += 1 }
                while left < right && sorted[right] == sorted[right + 1] { right -= 1 }
            } else if sum < 0 {
                left += 1   // precisa de soma maior
            } else {
                right -= 1  // precisa de soma menor
            }
        }
    }

    return result
}

// MARK: - Testes
assert(threeSum([-1, 0, 1, 2, -1, -4]) == [[-1, -1, 2], [-1, 0, 1]])
assert(threeSum([0, 1, 1]) == [])
assert(threeSum([0, 0, 0]) == [[0, 0, 0]])

print("3Sum: todos os testes passaram!")

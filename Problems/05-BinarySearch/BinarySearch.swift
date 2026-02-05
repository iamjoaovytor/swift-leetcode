// MARK: - Binary Search
// Link: https://leetcode.com/problems/binary-search/
// Dificuldade: Easy
//
// Dado um array ordenado de inteiros e um target, retorne o indice do target.
// Se nao existir, retorne -1. Deve ser O(log n).

// MARK: - Abordagem
// Classica busca binaria: compara com o meio, descarta metade a cada passo.
//
// Exemplo: nums = [-1, 0, 3, 5, 9, 12], target = 9
// - left=0, right=5, mid=2 -> nums[2]=3 < 9 -> left=3
// - left=3, right=5, mid=4 -> nums[4]=9 == 9 -> retorna 4!
//
// Cuidado: usar left + (right - left) / 2 em vez de (left + right) / 2
// para evitar overflow em linguagens com inteiros limitados.

// MARK: - Complexidade
// Tempo: O(log n) - divide o espaco pela metade a cada passo
// Espaco: O(1)

// MARK: - Solucao
func search(_ nums: [Int], _ target: Int) -> Int {
    var left = 0
    var right = nums.count - 1

    while left <= right {
        let mid = left + (right - left) / 2

        if nums[mid] == target {
            return mid
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }

    return -1
}

// MARK: - Testes
assert(search([-1, 0, 3, 5, 9, 12], 9) == 4)
assert(search([-1, 0, 3, 5, 9, 12], 2) == -1)
assert(search([5], 5) == 0)
assert(search([5], -5) == -1)

print("Binary Search: todos os testes passaram!")

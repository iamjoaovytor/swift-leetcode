// MARK: - Subsets
// Link: https://leetcode.com/problems/subsets/
// Dificuldade: Medium
//
// Dado um array de inteiros unicos, retorne todos os subconjuntos possiveis.
// O resultado nao pode conter subconjuntos duplicados.

// MARK: - Abordagem: Backtracking
// Para cada elemento, temos duas escolhas: incluir ou nao incluir.
// Isso gera uma arvore de decisao binaria com 2^n folhas.
//
// Exemplo: [1, 2, 3]
//                   []
//              /          \
//           [1]            []
//          /    \         /    \
//       [1,2]   [1]    [2]    []
//       /  \    / \    / \    / \
//   [1,2,3][1,2][1,3][1][2,3][2][3][]
//
// Resultados: [], [1], [2], [3], [1,2], [1,3], [2,3], [1,2,3]

// MARK: - Complexidade
// Tempo: O(n * 2^n) - 2^n subconjuntos, cada um leva O(n) para copiar
// Espaco: O(n) pilha de recursao

// MARK: - Solucao
func subsets(_ nums: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    var current: [Int] = []

    func backtrack(_ start: Int) {
        result.append(current) // todo estado e um subconjunto valido

        for i in start..<nums.count {
            current.append(nums[i])      // escolhe
            backtrack(i + 1)              // explora
            current.removeLast()          // desfaz (backtrack)
        }
    }

    backtrack(0)
    return result
}

// MARK: - Solucao iterativa (bit manipulation)
// Cada subconjunto corresponde a um numero binario de n bits.
// Bit 1 = inclui o elemento, bit 0 = nao inclui.
func subsetsIterative(_ nums: [Int]) -> [[Int]] {
    let n = nums.count
    var result: [[Int]] = []

    // 2^n combinacoes
    for mask in 0..<(1 << n) {
        var subset: [Int] = []
        for i in 0..<n {
            if mask & (1 << i) != 0 {
                subset.append(nums[i])
            }
        }
        result.append(subset)
    }

    return result
}

// MARK: - Testes
let result = subsets([1, 2, 3])
assert(result.count == 8) // 2^3 = 8 subconjuntos

let resultEmpty = subsets([])
assert(resultEmpty == [[]])

let resultSingle = subsets([1])
assert(resultSingle.count == 2) // [] e [1]

let resultIterative = subsetsIterative([1, 2, 3])
assert(resultIterative.count == 8)

print("Subsets: todos os testes passaram!")

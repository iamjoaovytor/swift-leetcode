# Backtracking

## Ideia
Construir solucoes incrementalmente, abandonando ("backtracking") caminhos que nao
levam a uma solucao valida. E basicamente DFS com "desfazer" a cada passo.

## Template classico

```swift
func backtrack(_ candidates: [Int], _ current: inout [Int], _ result: inout [[Int]], _ start: Int) {
    // Caso base: condicao de parada
    if /* condicao satisfeita */ {
        result.append(current)
        return
    }

    for i in start..<candidates.count {
        // Escolha
        current.append(candidates[i])

        // Explora
        backtrack(candidates, &current, &result, i + 1)

        // Desfaz (backtrack)
        current.removeLast()
    }
}
```

## Padroes comuns

### Subsets (todos os subconjuntos)
```swift
// Para [1,2,3] gera: [], [1], [1,2], [1,2,3], [1,3], [2], [2,3], [3]
func subsets(_ nums: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    var current: [Int] = []

    func backtrack(_ start: Int) {
        result.append(current)  // toda combinacao e valida
        for i in start..<nums.count {
            current.append(nums[i])
            backtrack(i + 1)
            current.removeLast()
        }
    }

    backtrack(0)
    return result
}
```

### Permutations (todas as ordens)
```swift
// Para [1,2,3] gera: [1,2,3], [1,3,2], [2,1,3], [2,3,1], [3,1,2], [3,2,1]
func permutations(_ nums: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    var current: [Int] = []
    var used = Array(repeating: false, count: nums.count)

    func backtrack() {
        if current.count == nums.count {
            result.append(current)
            return
        }
        for i in 0..<nums.count {
            if used[i] { continue }
            used[i] = true
            current.append(nums[i])
            backtrack()
            current.removeLast()
            used[i] = false
        }
    }

    backtrack()
    return result
}
```

## Diferenca: Subsets vs Permutations vs Combinations
- **Subsets**: ordem nao importa, use `start` para evitar duplicados
- **Permutations**: ordem importa, use `used[]` para marcar usados
- **Combinations**: como subsets, mas com tamanho fixo k

## Dica de poda (pruning)
Adicionar condicoes antes do loop para cortar ramos inuteis:

```swift
// Se a soma ja passou do target, nao precisa continuar
if currentSum > target { return }

// Se tem duplicados, pula para evitar resultados repetidos
if i > start && candidates[i] == candidates[i - 1] { continue }
```

## Complexidade tipica
- Tempo: O(2^n) para subsets, O(n!) para permutations
- Espaco: O(n) para a pilha de recursao

## Problemas classicos
- Subsets (Medium)
- Permutations (Medium)
- Combination Sum (Medium)
- Letter Combinations of a Phone Number (Medium)
- N-Queens (Hard)
- Sudoku Solver (Hard)

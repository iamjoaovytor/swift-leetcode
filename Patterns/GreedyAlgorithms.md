# Greedy Algorithms (Algoritmos Gulosos)

## Ideia
A cada passo, faz a escolha localmente otima, esperando que leve ao otimo global.
Diferente de DP, nao volta atras e nao explora todas as opcoes.

## Quando funciona?
- Quando a **escolha gulosa** e segura (nunca piora o resultado)
- Quando o problema tem **subestrutura otima** (subproblema otimo leva a solucao otima)
- Geralmente precisa de uma **prova** de que a estrategia gulosa funciona

## Template generico

```swift
func greedy(_ items: [Item]) -> Result {
    // 1. Ordena ou organiza os dados de alguma forma
    let sorted = items.sorted(by: someOrder)

    // 2. Itera e faz a melhor escolha local
    var result = initialValue
    for item in sorted {
        if canTake(item) {
            result = update(result, item)
        }
    }
    return result
}
```

## Exemplos classicos

### Merge Intervals
Ordena por inicio, merge se ha sobreposicao.
```swift
func merge(_ intervals: [[Int]]) -> [[Int]] {
    let sorted = intervals.sorted { $0[0] < $1[0] }
    var result: [[Int]] = [sorted[0]]

    for interval in sorted.dropFirst() {
        if interval[0] <= result.last![1] {
            result[result.count - 1][1] = max(result.last![1], interval[1])
        } else {
            result.append(interval)
        }
    }
    return result
}
```

### Jump Game
Mantém o alcance maximo a cada passo.
```swift
func canJump(_ nums: [Int]) -> Bool {
    var maxReach = 0
    for i in 0..<nums.count {
        if i > maxReach { return false }
        maxReach = max(maxReach, i + nums[i])
    }
    return true
}
```

## Greedy vs DP

| Aspecto | Greedy | DP |
|---------|--------|----|
| Escolha | Local, sem voltar | Explora todas |
| Subproblemas | Nao repete | Repete e cacheia |
| Prova | Precisa provar que funciona | Sempre funciona se modelado |
| Eficiencia | Geralmente O(n log n) | Geralmente O(n^2) ou mais |

## Dica
Se voce nao consegue provar que greedy funciona, use DP.
Greedy errado da resposta errada silenciosamente.

## Complexidade tipica
- Tempo: O(n log n) por causa do sort, ou O(n) se ja ordenado
- Espaco: O(1) a O(n)

## Problemas classicos
- Jump Game (Medium)
- Jump Game II (Medium)
- Merge Intervals (Medium)
- Gas Station (Medium)
- Task Scheduler (Medium)
- Partition Labels (Medium)

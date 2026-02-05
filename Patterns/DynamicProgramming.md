# Dynamic Programming (Programacao Dinamica)

## Ideia
Resolver problemas quebrando em subproblemas menores e armazenando resultados
para evitar recalculos. Se voce vê subproblemas repetidos, pense em DP.

## Duas abordagens

### 1. Top-Down (Memoization)
Comeca do problema grande, resolve recursivamente e cacheia resultados.

```swift
var memo: [Int: Int] = [:]

func fib(_ n: Int) -> Int {
    if n <= 1 { return n }
    if let cached = memo[n] { return cached }
    memo[n] = fib(n - 1) + fib(n - 2)
    return memo[n]!
}
```

### 2. Bottom-Up (Tabulation)
Comeca dos casos base e constroi ate o resultado final. Geralmente mais eficiente.

```swift
func fib(_ n: Int) -> Int {
    if n <= 1 { return n }
    var dp = Array(repeating: 0, count: n + 1)
    dp[1] = 1
    for i in 2...n {
        dp[i] = dp[i - 1] + dp[i - 2]
    }
    return dp[n]
}
```

### 3. Bottom-Up otimizado (espaco O(1))
Quando so precisa dos ultimos K estados:

```swift
func fib(_ n: Int) -> Int {
    if n <= 1 { return n }
    var prev2 = 0, prev1 = 1
    for _ in 2...n {
        let current = prev1 + prev2
        prev2 = prev1
        prev1 = current
    }
    return prev1
}
```

## Como identificar problemas de DP

1. **Pergunta "quantos caminhos/formas?"** -> provavelmente DP
2. **Pergunta "maximo/minimo de..."** -> provavelmente DP
3. **Escolhas em cada passo** (pegar ou nao pegar) -> DP
4. **Subproblemas se repetem** -> DP (vs Greedy onde nao repetem)

## Categorias comuns

| Categoria | Exemplo | Recorrencia tipica |
|-----------|---------|-------------------|
| 1D Linear | Climbing Stairs | dp[i] = dp[i-1] + dp[i-2] |
| Knapsack | Coin Change | dp[i] = min(dp[i], dp[i-coin] + 1) |
| Grid | Unique Paths | dp[i][j] = dp[i-1][j] + dp[i][j-1] |
| String | LCS | dp[i][j] baseado em dp[i-1][j-1], dp[i-1][j], dp[i][j-1] |
| Interval | Burst Balloons | dp[i][j] = max sobre k entre i e j |

## Framework para resolver

1. **Defina o estado**: o que dp[i] (ou dp[i][j]) representa?
2. **Escreva a recorrencia**: como dp[i] depende de estados anteriores?
3. **Identifique casos base**: dp[0] = ?, dp[1] = ?
4. **Determine a ordem de preenchimento**: da esquerda pra direita? diagonal?
5. **Otimize espaco** se possivel

## Complexidade tipica
- Tempo: O(n) a O(n^2) dependendo do problema
- Espaco: O(n) ou O(1) com otimizacao

## Problemas classicos (ordem de estudo)
1. Climbing Stairs (Easy) - DP mais simples, igual Fibonacci
2. House Robber (Medium) - decisao pegar/nao pegar
3. Coin Change (Medium) - Knapsack classico
4. Longest Increasing Subsequence (Medium) - subsequencia
5. Longest Common Subsequence (Medium) - 2D DP com strings
6. Unique Paths (Medium) - grid DP
7. Edit Distance (Medium) - 2D DP classico

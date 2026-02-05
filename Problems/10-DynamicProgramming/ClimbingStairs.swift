// MARK: - Climbing Stairs
// Link: https://leetcode.com/problems/climbing-stairs/
// Dificuldade: Easy
//
// Voce esta subindo uma escada com n degraus. A cada passo, pode subir 1 ou 2 degraus.
// De quantas formas distintas voce pode chegar ao topo?

// MARK: - Abordagem
// E literalmente Fibonacci! Para chegar ao degrau n, voce pode:
// - Vir do degrau n-1 (1 passo)
// - Vir do degrau n-2 (2 passos)
// Entao: dp[n] = dp[n-1] + dp[n-2]
//
// Exemplo: n = 5
// dp[1] = 1 (so uma forma: 1)
// dp[2] = 2 (1+1 ou 2)
// dp[3] = 3 (1+1+1, 1+2, 2+1)
// dp[4] = 5
// dp[5] = 8

// MARK: - Complexidade
// Tempo: O(n)
// Espaco: O(1) na versao otimizada

// MARK: - Solucao com DP array (mais didatica)
func climbStairsDP(_ n: Int) -> Int {
    if n <= 2 { return n }
    var dp = Array(repeating: 0, count: n + 1)
    dp[1] = 1
    dp[2] = 2
    for i in 3...n {
        dp[i] = dp[i - 1] + dp[i - 2]
    }
    return dp[n]
}

// MARK: - Solucao otimizada O(1) espaco
func climbStairs(_ n: Int) -> Int {
    if n <= 2 { return n }
    var prev2 = 1 // dp[i-2]
    var prev1 = 2 // dp[i-1]
    for _ in 3...n {
        let current = prev1 + prev2
        prev2 = prev1
        prev1 = current
    }
    return prev1
}

// MARK: - Testes
assert(climbStairs(1) == 1)
assert(climbStairs(2) == 2)
assert(climbStairs(3) == 3)
assert(climbStairs(4) == 5)
assert(climbStairs(5) == 8)
assert(climbStairs(10) == 89)

print("Climbing Stairs: todos os testes passaram!")

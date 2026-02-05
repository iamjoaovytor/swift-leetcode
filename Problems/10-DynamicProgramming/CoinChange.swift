// MARK: - Coin Change
// Link: https://leetcode.com/problems/coin-change/
// Dificuldade: Medium
//
// Dadas moedas de diferentes valores e um amount total,
// retorne o menor numero de moedas para completar o amount.
// Se impossivel, retorne -1.

// MARK: - Abordagem: DP Bottom-Up
// dp[i] = menor numero de moedas para completar o valor i.
// Para cada valor i, tenta cada moeda: dp[i] = min(dp[i], dp[i - coin] + 1)
//
// Exemplo: coins = [1, 3, 4], amount = 6
// dp[0] = 0 (nenhuma moeda para valor 0)
// dp[1] = 1 (1)
// dp[2] = 2 (1+1)
// dp[3] = 1 (3)
// dp[4] = 1 (4)
// dp[5] = 2 (4+1 ou 3+2... mas 3+1+1=3 moedas, 4+1=2 moedas)
// dp[6] = 2 (3+3)
//
// A chave: para dp[6], testa coin=1: dp[5]+1=3, coin=3: dp[3]+1=2, coin=4: dp[2]+1=3
// Minimo = 2

// MARK: - Complexidade
// Tempo: O(amount * coins.count)
// Espaco: O(amount)

// MARK: - Solucao
func coinChange(_ coins: [Int], _ amount: Int) -> Int {
    // dp[i] = menor numero de moedas para valor i
    // Inicializa com amount+1 (impossivel) como sentinela
    var dp = Array(repeating: amount + 1, count: amount + 1)
    dp[0] = 0

    guard amount > 0 else { return 0 }
    for i in 1...amount {
        for coin in coins {
            if coin <= i {
                dp[i] = min(dp[i], dp[i - coin] + 1)
            }
        }
    }

    return dp[amount] > amount ? -1 : dp[amount]
}

// MARK: - Testes
assert(coinChange([1, 5, 10, 25], 30) == 2)  // 25 + 5
assert(coinChange([1, 3, 4], 6) == 2)         // 3 + 3
assert(coinChange([2], 3) == -1)               // impossivel
assert(coinChange([1], 0) == 0)                // nenhuma moeda
assert(coinChange([1, 2, 5], 11) == 3)         // 5 + 5 + 1

print("Coin Change: todos os testes passaram!")

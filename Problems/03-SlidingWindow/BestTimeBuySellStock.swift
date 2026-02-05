// MARK: - Best Time to Buy and Sell Stock
// Link: https://leetcode.com/problems/best-time-to-buy-and-sell-stock/
// Dificuldade: Easy
//
// Dado um array onde prices[i] e o preco da acao no dia i,
// encontre o lucro maximo comprando e vendendo em dias diferentes.
// Voce so pode comprar ANTES de vender (nao pode vender no passado).

// MARK: - Abordagem
// Rastreia o menor preco visto ate agora (melhor dia para comprar).
// Para cada dia, calcula o lucro se vendesse naquele dia.
// Atualiza o lucro maximo.
//
// Exemplo: [7, 1, 5, 3, 6, 4]
// - dia 0: preco=7, min=7, lucro=0
// - dia 1: preco=1, min=1, lucro=0
// - dia 2: preco=5, min=1, lucro=4 (comprou por 1, vende por 5)
// - dia 3: preco=3, min=1, lucro=4
// - dia 4: preco=6, min=1, lucro=5 (comprou por 1, vende por 6) <- maximo!
// - dia 5: preco=4, min=1, lucro=5

// MARK: - Complexidade
// Tempo: O(n) - uma passada pelo array
// Espaco: O(1) - so duas variaveis

// MARK: - Solucao
func maxProfit(_ prices: [Int]) -> Int {
    var minPrice = Int.max
    var maxProfit = 0

    for price in prices {
        minPrice = min(minPrice, price)
        maxProfit = max(maxProfit, price - minPrice)
    }

    return maxProfit
}

// MARK: - Testes
assert(maxProfit([7, 1, 5, 3, 6, 4]) == 5)  // compra dia 1 (1), vende dia 4 (6)
assert(maxProfit([7, 6, 4, 3, 1]) == 0)       // precos so caem, nao compra
assert(maxProfit([1, 2]) == 1)
assert(maxProfit([2, 1, 4]) == 3)

print("Best Time to Buy and Sell Stock: todos os testes passaram!")

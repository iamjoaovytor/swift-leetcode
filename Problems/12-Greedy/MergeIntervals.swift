// MARK: - Merge Intervals
// Link: https://leetcode.com/problems/merge-intervals/
// Dificuldade: Medium
//
// Dado um array de intervalos [start, end], faca merge dos intervalos que se sobrepoe.

// MARK: - Abordagem: Greedy com Sort
// 1. Ordena por inicio
// 2. Para cada intervalo, se sobrepoe com o ultimo do resultado, faz merge
// 3. Se nao sobrepoe, adiciona como novo intervalo
//
// Exemplo: [[1,3],[2,6],[8,10],[15,18]]
// Ordenado: [[1,3],[2,6],[8,10],[15,18]]
// - [1,3]: result = [[1,3]]
// - [2,6]: 2 <= 3 (sobrepoe!) -> merge [1,6]. result = [[1,6]]
// - [8,10]: 8 > 6 (nao sobrepoe) -> result = [[1,6],[8,10]]
// - [15,18]: 15 > 10 -> result = [[1,6],[8,10],[15,18]]

// MARK: - Complexidade
// Tempo: O(n log n) por causa do sort
// Espaco: O(n) para o resultado

// MARK: - Solucao
func merge(_ intervals: [[Int]]) -> [[Int]] {
    guard !intervals.isEmpty else { return [] }

    let sorted = intervals.sorted { $0[0] < $1[0] }
    var result: [[Int]] = [sorted[0]]

    for interval in sorted.dropFirst() {
        // Sobrepoe com o ultimo intervalo no resultado?
        if interval[0] <= result[result.count - 1][1] {
            // Merge: expande o fim do ultimo intervalo
            result[result.count - 1][1] = max(result[result.count - 1][1], interval[1])
        } else {
            // Nao sobrepoe: adiciona novo intervalo
            result.append(interval)
        }
    }

    return result
}

// MARK: - Testes
assert(merge([[1,3],[2,6],[8,10],[15,18]]) == [[1,6],[8,10],[15,18]])
assert(merge([[1,4],[4,5]]) == [[1,5]])
assert(merge([[1,4],[0,4]]) == [[0,4]])
assert(merge([[1,4],[2,3]]) == [[1,4]]) // [2,3] totalmente contido em [1,4]
assert(merge([[1,4]]) == [[1,4]])

print("Merge Intervals: todos os testes passaram!")

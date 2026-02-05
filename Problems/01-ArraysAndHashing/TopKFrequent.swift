// MARK: - Top K Frequent Elements
// Link: https://leetcode.com/problems/top-k-frequent-elements/
// Dificuldade: Medium
//
// Dado um array de inteiros e um inteiro k, retorne os k elementos mais frequentes.

// MARK: - Abordagem: Bucket Sort
// 1. Conta a frequencia de cada numero com um Dictionary
// 2. Cria "buckets" onde o indice = frequencia
// 3. Percorre os buckets de tras pra frente (maior frequencia primeiro)
//
// Exemplo: nums = [1,1,1,2,2,3], k = 2
// - Frequencia: {1: 3, 2: 2, 3: 1}
// - Buckets: [[], [3], [2], [1], [], [], []]
//              0    1    2    3   4  5  6
// - De tras pra frente: bucket[3]=[1], bucket[2]=[2] -> resultado [1, 2]

// MARK: - Complexidade
// Tempo: O(n) - bucket sort nao precisa de comparacao
// Espaco: O(n)

// MARK: - Solucao (Bucket Sort)
func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
    // 1. Conta frequencias
    var freq: [Int: Int] = [:]
    for num in nums {
        freq[num, default: 0] += 1
    }

    // 2. Cria buckets (indice = frequencia)
    var buckets = Array(repeating: [Int](), count: nums.count + 1)
    for (num, count) in freq {
        buckets[count].append(num)
    }

    // 3. Coleta os top k de tras pra frente
    var result: [Int] = []
    for i in stride(from: buckets.count - 1, through: 0, by: -1) {
        for num in buckets[i] {
            result.append(num)
            if result.count == k { return result }
        }
    }

    return result
}

// MARK: - Solucao alternativa: usando sort (mais simples, O(n log n))
func topKFrequentSimple(_ nums: [Int], _ k: Int) -> [Int] {
    var freq: [Int: Int] = [:]
    for num in nums { freq[num, default: 0] += 1 }
    return Array(freq.sorted { $0.value > $1.value }.prefix(k).map(\.key))
}

// MARK: - Testes
let r1 = topKFrequent([1, 1, 1, 2, 2, 3], 2)
assert(Set(r1) == Set([1, 2]))

let r2 = topKFrequent([1], 1)
assert(r2 == [1])

let r3 = topKFrequent([4, 4, 4, 1, 1, 2, 2, 2, 3], 2)
assert(Set(r3) == Set([4, 2]) || Set(r3) == Set([2, 4]))

print("Top K Frequent: todos os testes passaram!")

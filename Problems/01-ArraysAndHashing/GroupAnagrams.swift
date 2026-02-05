// MARK: - Group Anagrams
// Link: https://leetcode.com/problems/group-anagrams/
// Dificuldade: Medium
//
// Dado um array de strings, agrupe os anagramas juntos.
// Anagrama = mesmas letras em ordem diferente ("eat" e "tea").

// MARK: - Abordagem
// Anagramas tem as mesmas letras. Se ordenarmos as letras, anagramas viram
// a mesma string. Usamos essa string ordenada como chave de um Dictionary.
//
// Exemplo: ["eat","tea","tan","ate","nat","bat"]
// - "eat" ordenado = "aet" -> grupo "aet": ["eat"]
// - "tea" ordenado = "aet" -> grupo "aet": ["eat", "tea"]
// - "tan" ordenado = "ant" -> grupo "ant": ["tan"]
// - etc.

// MARK: - Complexidade
// Tempo: O(n * k log k) onde n = numero de strings, k = comprimento maximo
// Espaco: O(n * k)

// MARK: - Solucao
func groupAnagrams(_ strs: [String]) -> [[String]] {
    var groups: [String: [String]] = [:]

    for str in strs {
        let key = String(str.sorted()) // ordena as letras
        groups[key, default: []].append(str)
    }

    return Array(groups.values)
}

// MARK: - Solucao alternativa: O(n * k) usando contagem de letras como chave
// Em vez de ordenar, conta a frequencia de cada letra.
func groupAnagramsOptimal(_ strs: [String]) -> [[String]] {
    var groups: [[Int]: [String]] = [:]

    for str in strs {
        var count = Array(repeating: 0, count: 26)
        for char in str.unicodeScalars {
            count[Int(char.value - Unicode.Scalar("a").value)] += 1
        }
        groups[count, default: []].append(str)
    }

    return Array(groups.values)
}

// MARK: - Testes
let result = groupAnagrams(["eat", "tea", "tan", "ate", "nat", "bat"])
// Deve ter 3 grupos: [eat,tea,ate], [tan,nat], [bat]
assert(result.count == 3)

let resultEmpty = groupAnagrams([""])
assert(resultEmpty == [[""]])

let resultSingle = groupAnagrams(["a"])
assert(resultSingle == [["a"]])

print("Group Anagrams: todos os testes passaram!")

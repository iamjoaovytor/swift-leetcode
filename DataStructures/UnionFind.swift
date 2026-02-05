// MARK: - Union-Find (Disjoint Set)
// Estrutura para agrupar elementos em conjuntos e verificar rapidamente
// se dois elementos pertencem ao mesmo grupo.
//
// Quando usar:
// - "Quantos grupos/componentes existem?"
// - Number of Islands (alternativa ao DFS)
// - Redundant Connection (detectar ciclos)
// - Accounts Merge
//
// Duas otimizacoes importantes:
// 1. Path Compression: ao buscar o pai, aponta direto para a raiz
// 2. Union by Rank: conecta a arvore menor na maior

// MARK: - Implementacao

struct UnionFind {
    private var parent: [Int]
    private var rank: [Int]
    private(set) var count: Int // numero de componentes

    init(_ n: Int) {
        parent = Array(0..<n)  // cada elemento e seu proprio pai
        rank = Array(repeating: 0, count: n)
        count = n
    }

    // Encontra a raiz do conjunto - O(alpha(n)) ~ O(1) amortizado
    // Path compression: todos os nos no caminho apontam direto para a raiz
    mutating func find(_ x: Int) -> Int {
        if parent[x] != x {
            parent[x] = find(parent[x]) // path compression
        }
        return parent[x]
    }

    // Une dois conjuntos - O(alpha(n)) ~ O(1) amortizado
    // Union by rank: arvore menor fica debaixo da maior
    mutating func union(_ x: Int, _ y: Int) -> Bool {
        let rootX = find(x)
        let rootY = find(y)

        if rootX == rootY { return false } // ja estao no mesmo conjunto

        if rank[rootX] < rank[rootY] {
            parent[rootX] = rootY
        } else if rank[rootX] > rank[rootY] {
            parent[rootY] = rootX
        } else {
            parent[rootY] = rootX
            rank[rootX] += 1
        }

        count -= 1
        return true
    }

    // Verifica se dois elementos estao no mesmo conjunto
    mutating func connected(_ x: Int, _ y: Int) -> Bool {
        find(x) == find(y)
    }
}

// MARK: - Complexidade
// | Operacao  | Tempo        | Espaco |
// |-----------|--------------|--------|
// | find      | O(alpha(n))  | O(1)   |
// | union     | O(alpha(n))  | O(1)   |
// | connected | O(alpha(n))  | O(1)   |
// alpha(n) = funcao inversa de Ackermann, praticamente O(1)

// MARK: - Testes
var uf = UnionFind(5)
// Inicialmente: {0}, {1}, {2}, {3}, {4} - 5 componentes

assert(uf.count == 5)
assert(uf.connected(0, 1) == false)

uf.union(0, 1)  // {0,1}, {2}, {3}, {4}
assert(uf.count == 4)
assert(uf.connected(0, 1) == true)

uf.union(2, 3)  // {0,1}, {2,3}, {4}
assert(uf.count == 3)

uf.union(1, 3)  // {0,1,2,3}, {4}
assert(uf.count == 2)
assert(uf.connected(0, 3) == true) // 0 e 3 agora estao conectados

assert(uf.connected(0, 4) == false) // 4 ainda esta isolado

print("UnionFind: todos os testes passaram!")

// MARK: - Graph (Grafo)
// Conjunto de vertices (nos) conectados por arestas.
// Pode ser direcionado (A -> B) ou nao-direcionado (A <-> B).
//
// Representacoes:
// 1. Adjacency List (lista de adjacencia) - mais usada no LeetCode
// 2. Adjacency Matrix (matriz) - util quando precisa checar se aresta existe em O(1)
// 3. Edge List (lista de arestas) - util para Union Find
//
// Quando usar:
// - Redes sociais, mapas, dependencias
// - Number of Islands, Course Schedule, Shortest Path

// MARK: - Adjacency List

struct Graph<T: Hashable> {
    private var adjacencyList: [T: [T]] = [:]

    // Adiciona vertice - O(1)
    mutating func addVertex(_ vertex: T) {
        if adjacencyList[vertex] == nil {
            adjacencyList[vertex] = []
        }
    }

    // Adiciona aresta (nao-direcionada) - O(1)
    mutating func addEdge(from source: T, to destination: T) {
        addVertex(source)
        addVertex(destination)
        adjacencyList[source]?.append(destination)
        adjacencyList[destination]?.append(source)
    }

    // Adiciona aresta direcionada - O(1)
    mutating func addDirectedEdge(from source: T, to destination: T) {
        addVertex(source)
        addVertex(destination)
        adjacencyList[source]?.append(destination)
    }

    // Vizinhos de um vertice - O(1)
    func neighbors(of vertex: T) -> [T] {
        adjacencyList[vertex] ?? []
    }

    var vertices: [T] { Array(adjacencyList.keys) }
}

// MARK: - BFS (Busca em Largura)
// Explora nivel por nivel. Usa FILA.
// Ideal para: caminho mais curto (sem peso), explorar por niveis
func bfs<T: Hashable>(_ graph: Graph<T>, start: T) -> [T] {
    var visited: Set<T> = [start]
    var queue: [T] = [start]
    var result: [T] = []

    while !queue.isEmpty {
        let vertex = queue.removeFirst()
        result.append(vertex)
        for neighbor in graph.neighbors(of: vertex) {
            if !visited.contains(neighbor) {
                visited.insert(neighbor)
                queue.append(neighbor)
            }
        }
    }
    return result
}

// MARK: - DFS (Busca em Profundidade)
// Explora o mais fundo possivel antes de voltar. Usa PILHA (ou recursao).
// Ideal para: detectar ciclos, componentes conectados, caminhos
func dfs<T: Hashable>(_ graph: Graph<T>, start: T) -> [T] {
    var visited: Set<T> = []
    var result: [T] = []

    func explore(_ vertex: T) {
        visited.insert(vertex)
        result.append(vertex)
        for neighbor in graph.neighbors(of: vertex) {
            if !visited.contains(neighbor) {
                explore(neighbor)
            }
        }
    }

    explore(start)
    return result
}

// MARK: - Grid como Grafo (muito comum no LeetCode!)
// Muitos problemas usam uma matriz 2D como grafo implicito.
// Vizinhos = celulas adjacentes (cima, baixo, esquerda, direita)

func gridNeighbors(row: Int, col: Int, rows: Int, cols: Int) -> [(Int, Int)] {
    let directions = [(-1, 0), (1, 0), (0, -1), (0, 1)]
    return directions.compactMap { dr, dc in
        let newRow = row + dr
        let newCol = col + dc
        guard newRow >= 0 && newRow < rows && newCol >= 0 && newCol < cols else {
            return nil
        }
        return (newRow, newCol)
    }
}

// MARK: - Complexidade
// | Operacao       | Adjacency List | Adjacency Matrix |
// |----------------|----------------|------------------|
// | Adicionar aresta | O(1)         | O(1)             |
// | Checar aresta  | O(V)           | O(1)             |
// | BFS / DFS      | O(V + E)       | O(V^2)           |
// | Espaco         | O(V + E)       | O(V^2)           |

// MARK: - Testes
var graph = Graph<Int>()
graph.addEdge(from: 1, to: 2)
graph.addEdge(from: 1, to: 3)
graph.addEdge(from: 2, to: 4)
graph.addEdge(from: 3, to: 4)
//   1 --- 2
//   |     |
//   3 --- 4

let bfsResult = bfs(graph, start: 1)
assert(bfsResult.first == 1)
assert(bfsResult.count == 4)

let dfsResult = dfs(graph, start: 1)
assert(dfsResult.first == 1)
assert(dfsResult.count == 4)

// Grid neighbors
let neighbors = gridNeighbors(row: 1, col: 1, rows: 3, cols: 3)
assert(neighbors.count == 4) // centro de 3x3 tem 4 vizinhos

let cornerNeighbors = gridNeighbors(row: 0, col: 0, rows: 3, cols: 3)
assert(cornerNeighbors.count == 2) // canto tem 2 vizinhos

print("Graph: todos os testes passaram!")

// MARK: - Graph
// A set of vertices (nodes) connected by edges.
// Can be directed (A -> B) or undirected (A <-> B).
//
// Representations:
// 1. Adjacency List - most commonly used in LeetCode
// 2. Adjacency Matrix - useful when checking edge existence in O(1)
// 3. Edge List - useful for Union Find
//
// When to use:
// - Social networks, maps, dependencies
// - Number of Islands, Course Schedule, Shortest Path

// MARK: - Adjacency List

struct Graph<T: Hashable> {
    private var adjacencyList: [T: [T]] = [:]

    // Add vertex - O(1)
    mutating func addVertex(_ vertex: T) {
        if adjacencyList[vertex] == nil {
            adjacencyList[vertex] = []
        }
    }

    // Add undirected edge - O(V) due to duplicate check
    mutating func addEdge(from source: T, to destination: T) {
        addVertex(source)
        addVertex(destination)
        if !(adjacencyList[source]?.contains(where: { $0 == destination }) ?? false) {
            adjacencyList[source]?.append(destination)
            adjacencyList[destination]?.append(source)
        }
    }

    // Add directed edge - O(V) due to duplicate check
    mutating func addDirectedEdge(from source: T, to destination: T) {
        addVertex(source)
        addVertex(destination)
        if !(adjacencyList[source]?.contains(where: { $0 == destination }) ?? false) {
            adjacencyList[source]?.append(destination)
        }
    }

    // Neighbors of a vertex - O(1)
    func neighbors(of vertex: T) -> [T] {
        adjacencyList[vertex] ?? []
    }

    var vertices: [T] { Array(adjacencyList.keys) }
}

// MARK: - BFS (Breadth-First Search)
// Explores level by level. Uses a QUEUE.
// Ideal for: shortest path (unweighted), level-order exploration
func bfs<T: Hashable>(_ graph: Graph<T>, start: T) -> [T] {
    var visited: Set<T> = [start]
    var queue: [T] = [start]
    var index = 0
    var result: [T] = []

    while index < queue.count {
        let vertex = queue[index]
        index += 1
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

// MARK: - DFS (Depth-First Search)
// Explores as deep as possible before backtracking. Uses a STACK (or recursion).
// Ideal for: cycle detection, connected components, path finding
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

// MARK: - Grid as Graph (very common in LeetCode!)
// Many problems use a 2D matrix as an implicit graph.
// Neighbors = adjacent cells (up, down, left, right)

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

// MARK: - Complexity
// | Operation      | Adjacency List | Adjacency Matrix |
// |----------------|----------------|------------------|
// | Add edge       | O(1)           | O(1)             |
// | Check edge     | O(V)           | O(1)             |
// | BFS / DFS      | O(V + E)       | O(V^2)           |
// | Space          | O(V + E)       | O(V^2)           |

// MARK: - Tests
var graph = Graph<Int>()
graph.addEdge(from: 1, to: 2)
graph.addEdge(from: 1, to: 3)
graph.addEdge(from: 2, to: 4)
graph.addEdge(from: 3, to: 4)
//   1 --- 2
//   |     |
//   3 --- 4

// Duplicate edge should not add extra neighbors
graph.addEdge(from: 1, to: 2)
assert(graph.neighbors(of: 1).filter { $0 == 2 }.count == 1)

let bfsResult = bfs(graph, start: 1)
assert(bfsResult.first == 1)
assert(bfsResult.count == 4)

let dfsResult = dfs(graph, start: 1)
assert(dfsResult.first == 1)
assert(dfsResult.count == 4)

// Grid neighbors
let neighbors = gridNeighbors(row: 1, col: 1, rows: 3, cols: 3)
assert(neighbors.count == 4) // center of 3x3 has 4 neighbors

let cornerNeighbors = gridNeighbors(row: 0, col: 0, rows: 3, cols: 3)
assert(cornerNeighbors.count == 2) // corner has 2 neighbors

print("Graph: all tests passed!")

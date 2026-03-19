// MARK: - Union-Find (Disjoint Set)
// A structure for grouping elements into sets and quickly checking
// whether two elements belong to the same group.
//
// When to use:
// - "How many groups/components exist?"
// - Number of Islands (alternative to DFS)
// - Redundant Connection (cycle detection)
// - Accounts Merge
//
// Two important optimizations:
// 1. Path Compression: when finding the root, point directly to it
// 2. Union by Rank: attach the smaller tree under the larger one

// MARK: - Implementation

struct UnionFind {
    private var parent: [Int]
    private var rank: [Int]
    private(set) var count: Int // number of components

    init(_ n: Int) {
        parent = Array(0..<n)  // each element is its own parent
        rank = Array(repeating: 0, count: n)
        count = n
    }

    // Find the root of the set - O(alpha(n)) ~ O(1) amortized
    // Path compression: all nodes on the path point directly to the root
    mutating func find(_ x: Int) -> Int {
        if parent[x] != x {
            parent[x] = find(parent[x]) // path compression
        }
        return parent[x]
    }

    // Unite two sets - O(alpha(n)) ~ O(1) amortized
    // Union by rank: smaller tree goes under the larger one
    mutating func union(_ x: Int, _ y: Int) -> Bool {
        let rootX = find(x)
        let rootY = find(y)

        if rootX == rootY { return false } // already in the same set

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

    // Check if two elements are in the same set
    mutating func connected(_ x: Int, _ y: Int) -> Bool {
        find(x) == find(y)
    }
}

// MARK: - Complexity
// | Operation | Time         | Space |
// |-----------|--------------|-------|
// | find      | O(alpha(n))  | O(1)  |
// | union     | O(alpha(n))  | O(1)  |
// | connected | O(alpha(n))  | O(1)  |
// alpha(n) = inverse Ackermann function, practically O(1)

// MARK: - Tests
var uf = UnionFind(5)
// Initially: {0}, {1}, {2}, {3}, {4} - 5 components

assert(uf.count == 5)
assert(uf.connected(0, 1) == false)

uf.union(0, 1)  // {0,1}, {2}, {3}, {4}
assert(uf.count == 4)
assert(uf.connected(0, 1) == true)

uf.union(2, 3)  // {0,1}, {2,3}, {4}
assert(uf.count == 3)

uf.union(1, 3)  // {0,1,2,3}, {4}
assert(uf.count == 2)
assert(uf.connected(0, 3) == true) // 0 and 3 are now connected

assert(uf.connected(0, 4) == false) // 4 is still isolated

print("UnionFind: all tests passed!")

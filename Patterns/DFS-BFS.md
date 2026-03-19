# DFS and BFS (Depth-First and Breadth-First Search)

## DFS - Depth-First Search
Goes as deep as possible before backtracking. Uses **recursion** or a **stack**.

```
    1
   / \
  2   3
 / \
4   5

DFS: 1 -> 2 -> 4 -> 5 -> 3
```

### DFS template for trees

```swift
func dfs(_ root: TreeNode?) {
    guard let root = root else { return }
    // pre-order: process BEFORE visiting children
    dfs(root.left)
    // in-order: process BETWEEN children
    dfs(root.right)
    // post-order: process AFTER visiting children
}
```

### DFS template for graphs/grids

```swift
func dfs(_ grid: inout [[Int]], _ row: Int, _ col: Int) {
    let rows = grid.count, cols = grid[0].count
    guard row >= 0, row < rows, col >= 0, col < cols else { return }
    guard grid[row][col] == 1 else { return }  // already visited or invalid

    grid[row][col] = 0  // mark as visited

    dfs(&grid, row - 1, col)  // up
    dfs(&grid, row + 1, col)  // down
    dfs(&grid, row, col - 1)  // left
    dfs(&grid, row, col + 1)  // right
}
```

## BFS - Breadth-First Search
Explores level by level. Uses a **queue**.

```
    1
   / \
  2   3
 / \
4   5

BFS: 1 -> 2 -> 3 -> 4 -> 5
```

### BFS template

```swift
func bfs(_ root: TreeNode?) -> [[Int]] {
    guard let root = root else { return [] }
    var result: [[Int]] = []
    var queue: [TreeNode] = [root]

    while !queue.isEmpty {
        var level: [Int] = []
        for _ in 0..<queue.count {
            let node = queue.removeFirst()
            level.append(node.val)
            if let left = node.left { queue.append(left) }
            if let right = node.right { queue.append(right) }
        }
        result.append(level)
    }
    return result
}
```

## When to use which?

| Scenario | DFS | BFS |
|----------|-----|-----|
| Shortest path (unweighted) | | X |
| Explore all paths | X | |
| Level by level | | X |
| Cycle detection | X | |
| Topological sort | X | |
| Connected components | X | X |

## Complexity
- Time: O(V + E) for graphs, O(n) for trees
- Space: O(V) for graphs, O(h) for DFS on trees, O(w) for BFS

## Classic problems
- Number of Islands (Medium) - DFS/BFS on grid
- Max Depth of Binary Tree (Easy) - DFS
- Level Order Traversal (Medium) - BFS
- Course Schedule (Medium) - DFS topological sort
- Word Ladder (Hard) - BFS

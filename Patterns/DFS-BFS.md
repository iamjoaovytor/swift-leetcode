# DFS e BFS (Busca em Profundidade e Largura)

## DFS - Depth-First Search
Vai o mais fundo possivel antes de voltar. Usa **recursao** ou **pilha**.

```
    1
   / \
  2   3
 / \
4   5

DFS: 1 -> 2 -> 4 -> 5 -> 3
```

### Template DFS para arvores

```swift
func dfs(_ root: TreeNode?) {
    guard let root = root else { return }
    // pre-order: processa ANTES de visitar filhos
    dfs(root.left)
    // in-order: processa ENTRE filhos
    dfs(root.right)
    // post-order: processa DEPOIS de visitar filhos
}
```

### Template DFS para grafos/grids

```swift
func dfs(_ grid: inout [[Int]], _ row: Int, _ col: Int) {
    let rows = grid.count, cols = grid[0].count
    guard row >= 0, row < rows, col >= 0, col < cols else { return }
    guard grid[row][col] == 1 else { return }  // ja visitado ou invalido

    grid[row][col] = 0  // marca como visitado

    dfs(&grid, row - 1, col)  // cima
    dfs(&grid, row + 1, col)  // baixo
    dfs(&grid, row, col - 1)  // esquerda
    dfs(&grid, row, col + 1)  // direita
}
```

## BFS - Breadth-First Search
Explora nivel por nivel. Usa **fila**.

```
    1
   / \
  2   3
 / \
4   5

BFS: 1 -> 2 -> 3 -> 4 -> 5
```

### Template BFS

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

## Quando usar qual?

| Cenario | DFS | BFS |
|---------|-----|-----|
| Caminho mais curto (sem peso) | | X |
| Explorar todos os caminhos | X | |
| Nível por nível | | X |
| Detectar ciclo | X | |
| Topological sort | X | |
| Componentes conectados | X | X |

## Complexidade
- Tempo: O(V + E) para grafos, O(n) para arvores
- Espaco: O(V) para grafos, O(h) para DFS em arvores, O(w) para BFS

## Problemas classicos
- Number of Islands (Medium) - DFS/BFS em grid
- Max Depth of Binary Tree (Easy) - DFS
- Level Order Traversal (Medium) - BFS
- Course Schedule (Medium) - DFS topological sort
- Word Ladder (Hard) - BFS

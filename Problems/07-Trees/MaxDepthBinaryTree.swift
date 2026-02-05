// MARK: - Maximum Depth of Binary Tree
// Link: https://leetcode.com/problems/maximum-depth-of-binary-tree/
// Dificuldade: Easy
//
// Dada a root de uma arvore binaria, retorne sua profundidade maxima.
// Profundidade = numero de nos no caminho mais longo da raiz ate uma folha.

// MARK: - Abordagem
// Recursao: a profundidade de um no e 1 + max(profundidade esquerda, profundidade direita).
// Caso base: no nil tem profundidade 0.
//
//     3         profundidade = 3
//    / \
//   9  20       profundidade esq = 1, dir = 2
//     /  \
//    15   7     profundidade = 1

// MARK: - Node
class TreeNode {
    var val: Int
    var left: TreeNode?
    var right: TreeNode?
    init(_ val: Int, _ left: TreeNode? = nil, _ right: TreeNode? = nil) {
        self.val = val
        self.left = left
        self.right = right
    }
}

// MARK: - Complexidade
// Tempo: O(n) - visita cada no uma vez
// Espaco: O(h) - h = altura da arvore (caso balanceado: log n, pior caso: n)

// MARK: - Solucao DFS recursiva
func maxDepth(_ root: TreeNode?) -> Int {
    guard let root = root else { return 0 }
    return 1 + max(maxDepth(root.left), maxDepth(root.right))
}

// MARK: - Solucao BFS (iterativa)
// Conta quantos niveis a arvore tem
func maxDepthBFS(_ root: TreeNode?) -> Int {
    guard let root = root else { return 0 }
    var queue: [TreeNode] = [root]
    var depth = 0

    while !queue.isEmpty {
        depth += 1
        for _ in 0..<queue.count {
            let node = queue.removeFirst()
            if let left = node.left { queue.append(left) }
            if let right = node.right { queue.append(right) }
        }
    }
    return depth
}

// MARK: - Testes
let root = TreeNode(3,
    TreeNode(9),
    TreeNode(20, TreeNode(15), TreeNode(7))
)
assert(maxDepth(root) == 3)
assert(maxDepthBFS(root) == 3)

assert(maxDepth(nil) == 0)
assert(maxDepth(TreeNode(1)) == 1)

print("Max Depth Binary Tree: todos os testes passaram!")

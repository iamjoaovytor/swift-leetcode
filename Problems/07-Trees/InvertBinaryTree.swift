// MARK: - Invert Binary Tree
// Link: https://leetcode.com/problems/invert-binary-tree/
// Dificuldade: Easy
//
// Dada a root de uma arvore binaria, inverta-a (espelha esquerda <-> direita).

// MARK: - Abordagem
// Recursao simples: para cada no, troca os filhos esquerdo e direito,
// depois inverte recursivamente cada subarvore.
//
//     4                4
//    / \     ->       / \
//   2   7            7   2
//  / \ / \          / \ / \
// 1  3 6  9        9  6 3  1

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
// Espaco: O(h) - altura da arvore (pilha de recursao)

// MARK: - Solucao
func invertTree(_ root: TreeNode?) -> TreeNode? {
    guard let root = root else { return nil }

    // Troca esquerda e direita
    let temp = root.left
    root.left = root.right
    root.right = temp

    // Inverte recursivamente
    invertTree(root.left)
    invertTree(root.right)

    return root
}

// Versao mais concisa com swap
func invertTreeSwap(_ root: TreeNode?) -> TreeNode? {
    guard let root = root else { return nil }
    (root.left, root.right) = (invertTree(root.right), invertTree(root.left))
    return root
}

// MARK: - Helper: converte arvore em array (level order) para testar
func treeToArray(_ root: TreeNode?) -> [Int] {
    guard let root = root else { return [] }
    var result: [Int] = []
    var queue: [TreeNode] = [root]
    while !queue.isEmpty {
        let node = queue.removeFirst()
        result.append(node.val)
        if let left = node.left { queue.append(left) }
        if let right = node.right { queue.append(right) }
    }
    return result
}

// MARK: - Testes
//     4
//    / \
//   2   7
//  / \ / \
// 1  3 6  9
let root = TreeNode(4,
    TreeNode(2, TreeNode(1), TreeNode(3)),
    TreeNode(7, TreeNode(6), TreeNode(9))
)

let inverted = invertTree(root)
// Level order da arvore invertida: 4, 7, 2, 9, 6, 3, 1
assert(treeToArray(inverted) == [4, 7, 2, 9, 6, 3, 1])

assert(invertTree(nil) == nil)

print("Invert Binary Tree: todos os testes passaram!")

// MARK: - Binary Tree (Arvore Binaria)
// Cada no tem no maximo dois filhos (left e right).
// BST (Binary Search Tree): left < node < right para todos os nos.
//
// Quando usar:
// - Busca, insercao e remocao em O(log n) com BST balanceada
// - Hierarquias naturais (sistema de arquivos, DOM)
// - Problemas de LeetCode com recursao

// MARK: - Implementacao

class TreeNode<T> {
    var val: T
    var left: TreeNode?
    var right: TreeNode?

    init(_ val: T, left: TreeNode? = nil, right: TreeNode? = nil) {
        self.val = val
        self.left = left
        self.right = right
    }
}

// MARK: - Travessias (formas de percorrer a arvore)
// Essas 3 travessias sao FUNDAMENTAIS para problemas de arvore no LeetCode.

// In-order: left -> node -> right
// Em uma BST, retorna os valores em ordem crescente!
func inorder<T>(_ root: TreeNode<T>?) -> [T] {
    guard let root = root else { return [] }
    return inorder(root.left) + [root.val] + inorder(root.right)
}

// Pre-order: node -> left -> right
// Util para serializar/copiar a arvore
func preorder<T>(_ root: TreeNode<T>?) -> [T] {
    guard let root = root else { return [] }
    return [root.val] + preorder(root.left) + preorder(root.right)
}

// Post-order: left -> right -> node
// Util para deletar a arvore ou calcular tamanho de subarvores
func postorder<T>(_ root: TreeNode<T>?) -> [T] {
    guard let root = root else { return [] }
    return postorder(root.left) + postorder(root.right) + [root.val]
}

// Level-order (BFS): nivel por nivel
// Usa uma fila para processar cada nivel da arvore
func levelOrder<T>(_ root: TreeNode<T>?) -> [[T]] {
    guard let root = root else { return [] }
    var result: [[T]] = []
    var queue: [TreeNode<T>] = [root]

    while !queue.isEmpty {
        let levelSize = queue.count
        var level: [T] = []
        for _ in 0..<levelSize {
            let node = queue.removeFirst()
            level.append(node.val)
            if let left = node.left { queue.append(left) }
            if let right = node.right { queue.append(right) }
        }
        result.append(level)
    }
    return result
}

// MARK: - Operacoes basicas

// Altura da arvore - O(n)
func height<T>(_ root: TreeNode<T>?) -> Int {
    guard let root = root else { return 0 }
    return 1 + max(height(root.left), height(root.right))
}

// Insercao em BST - O(log n) medio, O(n) pior caso
func insertBST(_ root: TreeNode<Int>?, _ val: Int) -> TreeNode<Int> {
    guard let root = root else { return TreeNode(val) }
    if val < root.val {
        root.left = insertBST(root.left, val)
    } else {
        root.right = insertBST(root.right, val)
    }
    return root
}

// Busca em BST - O(log n) medio
func searchBST(_ root: TreeNode<Int>?, _ val: Int) -> TreeNode<Int>? {
    guard let root = root else { return nil }
    if val == root.val { return root }
    return val < root.val ? searchBST(root.left, val) : searchBST(root.right, val)
}

// MARK: - Complexidade
// | Operacao (BST balanceada) | Tempo    | Espaco   |
// |---------------------------|----------|----------|
// | Busca                     | O(log n) | O(log n) |
// | Insercao                  | O(log n) | O(log n) |
// | Travessia                 | O(n)     | O(n)     |
// | Altura                    | O(n)     | O(n)     |

// MARK: - Testes
//       4
//      / \
//     2   6
//    / \ / \
//   1  3 5  7
var bst: TreeNode<Int>? = nil
for val in [4, 2, 6, 1, 3, 5, 7] {
    bst = insertBST(bst, val)
}

assert(inorder(bst) == [1, 2, 3, 4, 5, 6, 7])    // ordenado!
assert(preorder(bst) == [4, 2, 1, 3, 6, 5, 7])
assert(postorder(bst) == [1, 3, 2, 5, 7, 6, 4])
assert(levelOrder(bst) == [[4], [2, 6], [1, 3, 5, 7]])
assert(height(bst) == 3)
assert(searchBST(bst, 3)?.val == 3)
assert(searchBST(bst, 10) == nil)

print("BinaryTree: todos os testes passaram!")

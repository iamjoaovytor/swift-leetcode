// MARK: - Binary Tree
// Each node has at most two children (left and right).
// BST (Binary Search Tree): left < node < right for all nodes.
//
// When to use:
// - Search, insert and delete in O(log n) with balanced BST
// - Natural hierarchies (file system, DOM)
// - LeetCode problems with recursion

// MARK: - Implementation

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

// MARK: - Traversals (ways to traverse the tree)
// These 3 traversals are FUNDAMENTAL for tree problems on LeetCode.

// In-order: left -> node -> right
// In a BST, returns values in ascending order!
func inorder<T>(_ root: TreeNode<T>?) -> [T] {
    guard let root = root else { return [] }
    return inorder(root.left) + [root.val] + inorder(root.right)
}

// Pre-order: node -> left -> right
// Useful for serializing/copying the tree
func preorder<T>(_ root: TreeNode<T>?) -> [T] {
    guard let root = root else { return [] }
    return [root.val] + preorder(root.left) + preorder(root.right)
}

// Post-order: left -> right -> node
// Useful for deleting the tree or computing subtree sizes
func postorder<T>(_ root: TreeNode<T>?) -> [T] {
    guard let root = root else { return [] }
    return postorder(root.left) + postorder(root.right) + [root.val]
}

// Level-order (BFS): level by level
// Uses a queue to process each level of the tree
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

// MARK: - Basic operations

// Tree height - O(n)
func height<T>(_ root: TreeNode<T>?) -> Int {
    guard let root = root else { return 0 }
    return 1 + max(height(root.left), height(root.right))
}

// BST insertion - O(log n) average, O(n) worst case
func insertBST(_ root: TreeNode<Int>?, _ val: Int) -> TreeNode<Int> {
    guard let root = root else { return TreeNode(val) }
    if val < root.val {
        root.left = insertBST(root.left, val)
    } else {
        root.right = insertBST(root.right, val)
    }
    return root
}

// BST search - O(log n) average
func searchBST(_ root: TreeNode<Int>?, _ val: Int) -> TreeNode<Int>? {
    guard let root = root else { return nil }
    if val == root.val { return root }
    return val < root.val ? searchBST(root.left, val) : searchBST(root.right, val)
}

// MARK: - Complexity
// | Operation (balanced BST) | Time     | Space    |
// |--------------------------|----------|----------|
// | Search                   | O(log n) | O(log n) |
// | Insertion                | O(log n) | O(log n) |
// | Traversal                | O(n)     | O(n)     |
// | Height                   | O(n)     | O(n)     |

// MARK: - Tests
//       4
//      / \
//     2   6
//    / \ / \
//   1  3 5  7
var bst: TreeNode<Int>? = nil
for val in [4, 2, 6, 1, 3, 5, 7] {
    bst = insertBST(bst, val)
}

assert(inorder(bst) == [1, 2, 3, 4, 5, 6, 7])    // sorted!
assert(preorder(bst) == [4, 2, 1, 3, 6, 5, 7])
assert(postorder(bst) == [1, 3, 2, 5, 7, 6, 4])
assert(levelOrder(bst) == [[4], [2, 6], [1, 3, 5, 7]])
assert(height(bst) == 3)
assert(searchBST(bst, 3)?.val == 3)
assert(searchBST(bst, 10) == nil)

print("BinaryTree: all tests passed!")

// MARK: - Invert Binary Tree
// Link: https://leetcode.com/problems/invert-binary-tree/
// Difficulty: Easy
//
// Given the root of a binary tree, invert it (mirror left <-> right).

// MARK: - Approach
// Simple recursion: for each node, swap the left and right children,
// then recursively invert each subtree.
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

// MARK: - Complexity
// Time: O(n) - visits each node once
// Space: O(h) - tree height (recursion stack)

// MARK: - Solution
@discardableResult
func invertTree(_ root: TreeNode?) -> TreeNode? {
    guard let root = root else { return nil }

    // Swap left and right
    let temp = root.left
    root.left = root.right
    root.right = temp

    // Recursively invert
    invertTree(root.left)
    invertTree(root.right)

    return root
}

// Concise version with swap
func invertTreeSwap(_ root: TreeNode?) -> TreeNode? {
    guard let root = root else { return nil }
    (root.left, root.right) = (invertTree(root.right), invertTree(root.left))
    return root
}

// MARK: - Helper: convert tree to array (level order) for testing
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

// MARK: - Tests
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
// Level order of inverted tree: 4, 7, 2, 9, 6, 3, 1
assert(treeToArray(inverted) == [4, 7, 2, 9, 6, 3, 1])

assert(invertTree(nil) == nil)

print("Invert Binary Tree: all tests passed!")

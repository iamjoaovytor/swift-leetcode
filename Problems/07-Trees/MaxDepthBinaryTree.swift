// MARK: - Maximum Depth of Binary Tree
// Link: https://leetcode.com/problems/maximum-depth-of-binary-tree/
// Difficulty: Easy
//
// Given the root of a binary tree, return its maximum depth.
// Depth = number of nodes on the longest path from root to a leaf.

// MARK: - Approach
// Recursion: the depth of a node is 1 + max(left depth, right depth).
// Base case: nil node has depth 0.
//
//     3         depth = 3
//    / \
//   9  20       left depth = 1, right depth = 2
//     /  \
//    15   7     depth = 1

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
// Space: O(h) - h = tree height (balanced: log n, worst case: n)

// MARK: - DFS recursive solution
func maxDepth(_ root: TreeNode?) -> Int {
    guard let root = root else { return 0 }
    return 1 + max(maxDepth(root.left), maxDepth(root.right))
}

// MARK: - BFS iterative solution
// Counts how many levels the tree has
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

// MARK: - Tests
let root = TreeNode(3,
    TreeNode(9),
    TreeNode(20, TreeNode(15), TreeNode(7))
)
assert(maxDepth(root) == 3)
assert(maxDepthBFS(root) == 3)

assert(maxDepth(nil) == 0)
assert(maxDepth(TreeNode(1)) == 1)

print("Max Depth Binary Tree: all tests passed!")

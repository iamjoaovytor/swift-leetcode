// MARK: - Number of Islands
// Link: https://leetcode.com/problems/number-of-islands/
// Difficulty: Medium
//
// Given a 2D grid of '1's (land) and '0's (water), count the number of islands.
// An island is formed by '1's connected horizontally/vertically.

// MARK: - Approach: DFS on Grid
// For each cell with '1', run DFS to mark the entire island as visited ('0').
// Each time we find a new unvisited '1', it's a new island.
//
// Example:
// 1 1 0 0 0     0 0 0 0 0     DFS from (0,0)
// 1 1 0 0 0  -> 0 0 0 0 0     marks the whole island as 0
// 0 0 1 0 0     0 0 1 0 0     finds (2,2) = 1 -> new island!
// 0 0 0 1 1     0 0 0 1 1     finds (3,3) = 1 -> new island!
// Total: 3 islands

// MARK: - Complexity
// Time: O(m * n) where m = rows, n = columns
// Space: O(m * n) worst case in recursion stack

// MARK: - Solution
func numIslands(_ grid: [[Character]]) -> Int {
    var grid = grid // mutable copy
    let rows = grid.count
    guard rows > 0 else { return 0 }
    let cols = grid[0].count

    func dfs(_ row: Int, _ col: Int) {
        // Out of bounds or water -> return
        guard row >= 0, row < rows, col >= 0, col < cols else { return }
        guard grid[row][col] == "1" else { return }

        grid[row][col] = "0" // mark as visited

        // Explore 4 directions
        dfs(row - 1, col) // up
        dfs(row + 1, col) // down
        dfs(row, col - 1) // left
        dfs(row, col + 1) // right
    }

    var islands = 0
    for row in 0..<rows {
        for col in 0..<cols {
            if grid[row][col] == "1" {
                islands += 1
                dfs(row, col) // mark the entire island
            }
        }
    }

    return islands
}

// MARK: - Tests
let grid1: [[Character]] = [
    ["1", "1", "1", "1", "0"],
    ["1", "1", "0", "1", "0"],
    ["1", "1", "0", "0", "0"],
    ["0", "0", "0", "0", "0"]
]
assert(numIslands(grid1) == 1)

let grid2: [[Character]] = [
    ["1", "1", "0", "0", "0"],
    ["1", "1", "0", "0", "0"],
    ["0", "0", "1", "0", "0"],
    ["0", "0", "0", "1", "1"]
]
assert(numIslands(grid2) == 3)

assert(numIslands([]) == 0)

print("Number of Islands: all tests passed!")

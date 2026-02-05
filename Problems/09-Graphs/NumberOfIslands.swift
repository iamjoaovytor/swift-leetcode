// MARK: - Number of Islands
// Link: https://leetcode.com/problems/number-of-islands/
// Dificuldade: Medium
//
// Dada uma grid 2D de '1's (terra) e '0's (agua), conte o numero de ilhas.
// Uma ilha e formada por '1's conectados horizontalmente/verticalmente.

// MARK: - Abordagem: DFS em Grid
// Para cada celula com '1', faz DFS para marcar toda a ilha como visitada ('0').
// Cada vez que encontramos um novo '1' nao visitado, e uma nova ilha.
//
// Exemplo:
// 1 1 0 0 0     0 0 0 0 0     DFS a partir de (0,0)
// 1 1 0 0 0  -> 0 0 0 0 0     marca toda a ilha como 0
// 0 0 1 0 0     0 0 1 0 0     encontra (2,2) = 1 -> nova ilha!
// 0 0 0 1 1     0 0 0 1 1     encontra (3,3) = 1 -> nova ilha!
// Total: 3 ilhas

// MARK: - Complexidade
// Tempo: O(m * n) onde m = linhas, n = colunas
// Espaco: O(m * n) pior caso na pilha de recursao

// MARK: - Solucao
func numIslands(_ grid: [[Character]]) -> Int {
    var grid = grid // copia mutavel
    let rows = grid.count
    guard rows > 0 else { return 0 }
    let cols = grid[0].count

    func dfs(_ row: Int, _ col: Int) {
        // Fora dos limites ou agua -> retorna
        guard row >= 0, row < rows, col >= 0, col < cols else { return }
        guard grid[row][col] == "1" else { return }

        grid[row][col] = "0" // marca como visitado

        // Explora 4 direcoes
        dfs(row - 1, col) // cima
        dfs(row + 1, col) // baixo
        dfs(row, col - 1) // esquerda
        dfs(row, col + 1) // direita
    }

    var islands = 0
    for row in 0..<rows {
        for col in 0..<cols {
            if grid[row][col] == "1" {
                islands += 1
                dfs(row, col) // marca toda a ilha
            }
        }
    }

    return islands
}

// MARK: - Testes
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

print("Number of Islands: todos os testes passaram!")

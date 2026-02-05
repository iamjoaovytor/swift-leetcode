// MARK: - Stack (Pilha)
// Estrutura LIFO (Last In, First Out) - o ultimo a entrar e o primeiro a sair.
// Pense numa pilha de pratos: voce coloca e tira do topo.
//
// Quando usar:
// - Parenteses balanceados, expressoes matematicas
// - DFS (busca em profundidade)
// - Undo/Redo
// - Monotonic stack para "proximo maior/menor elemento"

// MARK: - Implementacao

struct Stack<T> {
    private var elements: [T] = []

    // Coloca no topo - O(1) amortizado
    mutating func push(_ val: T) {
        elements.append(val)
    }

    // Remove do topo - O(1)
    @discardableResult
    mutating func pop() -> T? {
        elements.popLast()
    }

    // Olha o topo sem remover - O(1)
    var peek: T? {
        elements.last
    }

    var isEmpty: Bool {
        elements.isEmpty
    }

    var count: Int {
        elements.count
    }
}

// MARK: - Complexidade
// | Operacao | Tempo      | Espaco |
// |----------|------------|--------|
// | push     | O(1) amort | O(1)   |
// | pop      | O(1)       | O(1)   |
// | peek     | O(1)       | O(1)   |

// MARK: - Testes
var stack = Stack<Int>()
stack.push(1)
stack.push(2)
stack.push(3)

assert(stack.peek == 3)
assert(stack.pop() == 3)
assert(stack.pop() == 2)
assert(stack.count == 1)
assert(stack.isEmpty == false)
assert(stack.pop() == 1)
assert(stack.isEmpty == true)

print("Stack: todos os testes passaram!")

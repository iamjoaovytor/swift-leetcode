// MARK: - Queue (Fila)
// Estrutura FIFO (First In, First Out) - o primeiro a entrar e o primeiro a sair.
// Pense numa fila de banco: quem chega primeiro e atendido primeiro.
//
// Quando usar:
// - BFS (busca em largura)
// - Processamento em ordem de chegada
// - Sliding window (janela deslizante)

// MARK: - Implementacao simples (com Array)
// Nota: dequeue O(n) porque Array.removeFirst() desloca todos os elementos.
// Para producao, use uma implementacao com dois arrays ou linked list.

struct SimpleQueue<T> {
    private var elements: [T] = []

    mutating func enqueue(_ val: T) {
        elements.append(val)
    }

    @discardableResult
    mutating func dequeue() -> T? {
        guard !elements.isEmpty else { return nil }
        return elements.removeFirst() // O(n) - nao ideal
    }

    var peek: T? { elements.first }
    var isEmpty: Bool { elements.isEmpty }
    var count: Int { elements.count }
}

// MARK: - Implementacao eficiente (com dois arrays)
// Truque: usa dois arrays internos. Quando o array de saida esvazia,
// inverte o de entrada e usa como saida. Isso da O(1) amortizado.

struct Queue<T> {
    private var inbox: [T] = []   // onde novos elementos entram
    private var outbox: [T] = []  // de onde elementos saem (invertido)

    mutating func enqueue(_ val: T) {
        inbox.append(val)
    }

    @discardableResult
    mutating func dequeue() -> T? {
        if outbox.isEmpty {
            outbox = inbox.reversed()
            inbox.removeAll()
        }
        return outbox.popLast()
    }

    var peek: T? {
        mutating get {
            if outbox.isEmpty {
                outbox = inbox.reversed()
                inbox.removeAll()
            }
            return outbox.last
        }
    }

    var isEmpty: Bool { inbox.isEmpty && outbox.isEmpty }
    var count: Int { inbox.count + outbox.count }
}

// MARK: - Complexidade (Queue eficiente)
// | Operacao | Tempo      | Espaco |
// |----------|------------|--------|
// | enqueue  | O(1) amort | O(1)   |
// | dequeue  | O(1) amort | O(1)   |
// | peek     | O(1) amort | O(1)   |

// MARK: - Testes
var queue = Queue<Int>()
queue.enqueue(1)
queue.enqueue(2)
queue.enqueue(3)

assert(queue.dequeue() == 1) // FIFO: primeiro a entrar, primeiro a sair
assert(queue.dequeue() == 2)
assert(queue.count == 1)
assert(queue.dequeue() == 3)
assert(queue.isEmpty == true)

print("Queue: todos os testes passaram!")

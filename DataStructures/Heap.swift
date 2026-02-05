// MARK: - Heap (Min-Heap / Max-Heap)
// Arvore binaria completa onde o pai e sempre menor (min) ou maior (max) que os filhos.
// Implementada como array: para o indice i, filhos em 2i+1 e 2i+2, pai em (i-1)/2.
//
// Quando usar:
// - "K maiores/menores" elementos
// - Mediana de um stream
// - Merge de K listas ordenadas
// - Dijkstra (caminho mais curto)
//
// Swift nao tem Heap nativo (diferente de Python com heapq).
// Voce precisa implementar ou usar a lib Collections da Apple.

// MARK: - Implementacao

struct Heap<T: Comparable> {
    private var elements: [T] = []
    private let comparator: (T, T) -> Bool

    // Min-heap: { $0 < $1 }, Max-heap: { $0 > $1 }
    init(comparator: @escaping (T, T) -> Bool) {
        self.comparator = comparator
    }

    static func minHeap() -> Heap<T> { Heap { $0 < $1 } }
    static func maxHeap() -> Heap<T> { Heap { $0 > $1 } }

    var count: Int { elements.count }
    var isEmpty: Bool { elements.isEmpty }
    var peek: T? { elements.first }

    // Insere um elemento - O(log n)
    // Coloca no final e "sobe" (sift up) ate a posicao correta
    mutating func insert(_ val: T) {
        elements.append(val)
        siftUp(from: elements.count - 1)
    }

    // Remove o topo (min ou max) - O(log n)
    // Troca o topo com o ultimo, remove, e "desce" (sift down) o novo topo
    @discardableResult
    mutating func remove() -> T? {
        guard !elements.isEmpty else { return nil }
        if elements.count == 1 { return elements.removeLast() }
        let top = elements[0]
        elements[0] = elements.removeLast()
        siftDown(from: 0)
        return top
    }

    // Sobe o elemento ate a posicao correta
    private mutating func siftUp(from index: Int) {
        var child = index
        var parent = (child - 1) / 2
        while child > 0 && comparator(elements[child], elements[parent]) {
            elements.swapAt(child, parent)
            child = parent
            parent = (child - 1) / 2
        }
    }

    // Desce o elemento ate a posicao correta
    private mutating func siftDown(from index: Int) {
        var parent = index
        while true {
            let left = 2 * parent + 1
            let right = 2 * parent + 2
            var candidate = parent

            if left < elements.count && comparator(elements[left], elements[candidate]) {
                candidate = left
            }
            if right < elements.count && comparator(elements[right], elements[candidate]) {
                candidate = right
            }
            if candidate == parent { return }
            elements.swapAt(parent, candidate)
            parent = candidate
        }
    }
}

// MARK: - Complexidade
// | Operacao | Tempo    | Espaco |
// |----------|----------|--------|
// | insert   | O(log n) | O(1)   |
// | remove   | O(log n) | O(1)   |
// | peek     | O(1)     | O(1)   |
// | build    | O(n)     | O(n)   |

// MARK: - Testes

// Min-Heap
var minHeap = Heap<Int>.minHeap()
for val in [5, 3, 8, 1, 4] {
    minHeap.insert(val)
}
assert(minHeap.peek == 1)
assert(minHeap.remove() == 1)
assert(minHeap.remove() == 3)
assert(minHeap.remove() == 4)

// Max-Heap
var maxHeap = Heap<Int>.maxHeap()
for val in [5, 3, 8, 1, 4] {
    maxHeap.insert(val)
}
assert(maxHeap.peek == 8)
assert(maxHeap.remove() == 8)
assert(maxHeap.remove() == 5)

print("Heap: todos os testes passaram!")

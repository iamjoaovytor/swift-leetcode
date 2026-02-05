// MARK: - Kth Largest Element in an Array
// Link: https://leetcode.com/problems/kth-largest-element-in-an-array/
// Dificuldade: Medium
//
// Dado um array de inteiros e um inteiro k, retorne o k-esimo maior elemento.
// Nota: e o k-esimo na ordem ordenada, nao o k-esimo distinto.

// MARK: - Abordagem 1: Min-Heap de tamanho K
// Mantem um min-heap com no maximo k elementos. O topo sempre sera
// o k-esimo maior. Quando o heap tem mais de k elementos, remove o menor.
//
// Exemplo: nums = [3,2,1,5,6,4], k = 2
// - Insere 3: heap = [3]
// - Insere 2: heap = [2, 3]
// - Insere 1: heap tem 3 > k=2, remove min(1): heap = [2, 3]
// - Insere 5: heap tem 3 > k=2, remove min(2): heap = [3, 5]
// - Insere 6: remove min(3): heap = [5, 6]
// - Insere 4: remove min(4): heap = [5, 6]
// Topo = 5 -> resposta!

// MARK: - Mini Heap para este problema
struct MinHeap {
    private var elements: [Int] = []

    var count: Int { elements.count }
    var peek: Int? { elements.first }

    mutating func insert(_ val: Int) {
        elements.append(val)
        siftUp(elements.count - 1)
    }

    @discardableResult
    mutating func remove() -> Int? {
        guard !elements.isEmpty else { return nil }
        if elements.count == 1 { return elements.removeLast() }
        let top = elements[0]
        elements[0] = elements.removeLast()
        siftDown(0)
        return top
    }

    private mutating func siftUp(_ index: Int) {
        var child = index
        while child > 0 {
            let parent = (child - 1) / 2
            guard elements[child] < elements[parent] else { break }
            elements.swapAt(child, parent)
            child = parent
        }
    }

    private mutating func siftDown(_ index: Int) {
        var parent = index
        while true {
            var smallest = parent
            let left = 2 * parent + 1, right = 2 * parent + 2
            if left < elements.count && elements[left] < elements[smallest] { smallest = left }
            if right < elements.count && elements[right] < elements[smallest] { smallest = right }
            if smallest == parent { break }
            elements.swapAt(parent, smallest)
            parent = smallest
        }
    }
}

// MARK: - Complexidade
// Heap: Tempo O(n log k), Espaco O(k)
// Sort: Tempo O(n log n), Espaco O(n)

// MARK: - Solucao com Heap
func findKthLargest(_ nums: [Int], _ k: Int) -> Int {
    var heap = MinHeap()
    for num in nums {
        heap.insert(num)
        if heap.count > k {
            heap.remove()
        }
    }
    return heap.peek!
}

// MARK: - Solucao simples com Sort (para comparacao)
func findKthLargestSort(_ nums: [Int], _ k: Int) -> Int {
    nums.sorted(by: >)[k - 1]
}

// MARK: - Testes
assert(findKthLargest([3, 2, 1, 5, 6, 4], 2) == 5)
assert(findKthLargest([3, 2, 3, 1, 2, 4, 5, 5, 6], 4) == 4)
assert(findKthLargest([1], 1) == 1)

print("Kth Largest Element: todos os testes passaram!")

// MARK: - Reverse Linked List
// Link: https://leetcode.com/problems/reverse-linked-list/
// Dificuldade: Easy
//
// Dada a head de uma singly linked list, inverta a lista e retorne a nova head.

// MARK: - Abordagem iterativa
// Mantemos tres ponteiros: prev, current, next.
// Para cada no, apontamos o next para o anterior (invertendo a direcao).
//
// Exemplo: 1 -> 2 -> 3 -> nil
// - prev=nil, curr=1: 1.next = nil,    prev=1, curr=2    | nil <- 1   2 -> 3
// - prev=1,   curr=2: 2.next = 1,      prev=2, curr=3    | nil <- 1 <- 2   3
// - prev=2,   curr=3: 3.next = 2,      prev=3, curr=nil  | nil <- 1 <- 2 <- 3
// Resultado: 3 -> 2 -> 1 -> nil

// MARK: - Node
class ListNode {
    var val: Int
    var next: ListNode?
    init(_ val: Int, _ next: ListNode? = nil) {
        self.val = val
        self.next = next
    }
}

// MARK: - Complexidade
// Tempo: O(n)
// Espaco: O(1) iterativo, O(n) recursivo

// MARK: - Solucao iterativa
func reverseList(_ head: ListNode?) -> ListNode? {
    var prev: ListNode? = nil
    var current = head

    while let curr = current {
        let next = curr.next  // salva o proximo
        curr.next = prev      // inverte o ponteiro
        prev = curr           // avanca prev
        current = next        // avanca current
    }

    return prev
}

// MARK: - Solucao recursiva
// A ideia: inverte o resto da lista e faz o proximo apontar de volta para mim.
func reverseListRecursive(_ head: ListNode?) -> ListNode? {
    // Caso base: lista vazia ou so um no
    guard let head = head, let next = head.next else { return head }

    let newHead = reverseListRecursive(next)
    next.next = head   // o proximo aponta de volta para mim
    head.next = nil    // eu aponto para nil (sou o novo final)
    return newHead
}

// MARK: - Helper para testes
func toArray(_ head: ListNode?) -> [Int] {
    var result: [Int] = []
    var current = head
    while let node = current {
        result.append(node.val)
        current = node.next
    }
    return result
}

func fromArray(_ arr: [Int]) -> ListNode? {
    let dummy = ListNode(0)
    var current = dummy
    for val in arr {
        current.next = ListNode(val)
        current = current.next!
    }
    return dummy.next
}

// MARK: - Testes
let list1 = fromArray([1, 2, 3, 4, 5])
assert(toArray(reverseList(list1)) == [5, 4, 3, 2, 1])

let list2 = fromArray([1, 2])
assert(toArray(reverseListRecursive(list2)) == [2, 1])

assert(reverseList(nil) == nil)

print("Reverse Linked List: todos os testes passaram!")

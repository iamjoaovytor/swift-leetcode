// MARK: - Linked List (Lista Ligada)
// Uma sequencia de nos onde cada no aponta para o proximo.
// Diferente de Array, nao tem acesso por indice O(1), mas insercao/remocao no inicio e O(1).
//
// Quando usar:
// - Precisa inserir/remover do inicio frequentemente
// - Nao precisa de acesso aleatorio
// - Filas e pilhas podem ser implementadas com linked lists

// MARK: - Implementacao

class ListNode<T> {
    var val: T
    var next: ListNode?

    init(_ val: T, next: ListNode? = nil) {
        self.val = val
        self.next = next
    }
}

// Lista ligada simples com operacoes basicas
struct LinkedList<T> {
    var head: ListNode<T>?

    // Insere no inicio - O(1)
    mutating func prepend(_ val: T) {
        head = ListNode(val, next: head)
    }

    // Insere no final - O(n) porque precisa percorrer ate o fim
    mutating func append(_ val: T) {
        guard let head = head else {
            self.head = ListNode(val)
            return
        }
        var current = head
        while let next = current.next {
            current = next
        }
        current.next = ListNode(val)
    }

    // Remove o primeiro elemento - O(1)
    @discardableResult
    mutating func removeFirst() -> T? {
        let val = head?.val
        head = head?.next
        return val
    }

    // Busca um valor - O(n)
    func contains(_ val: T) -> Bool where T: Equatable {
        var current = head
        while let node = current {
            if node.val == val { return true }
            current = node.next
        }
        return false
    }

    // Conta os elementos - O(n)
    var count: Int {
        var count = 0
        var current = head
        while current != nil {
            count += 1
            current = current?.next
        }
        return count
    }

    // Converte para array (util para testes)
    func toArray() -> [T] {
        var result: [T] = []
        var current = head
        while let node = current {
            result.append(node.val)
            current = node.next
        }
        return result
    }
}

// MARK: - Complexidade
// | Operacao      | Tempo | Espaco |
// |---------------|-------|--------|
// | prepend       | O(1)  | O(1)   |
// | append        | O(n)  | O(1)   |
// | removeFirst   | O(1)  | O(1)   |
// | contains      | O(n)  | O(1)   |
// | count         | O(n)  | O(1)   |

// MARK: - Testes
var list = LinkedList<Int>()
list.append(1)
list.append(2)
list.append(3)
assert(list.toArray() == [1, 2, 3])

list.prepend(0)
assert(list.toArray() == [0, 1, 2, 3])

assert(list.removeFirst() == 0)
assert(list.toArray() == [1, 2, 3])

assert(list.contains(2) == true)
assert(list.contains(5) == false)
assert(list.count == 3)

print("LinkedList: todos os testes passaram!")

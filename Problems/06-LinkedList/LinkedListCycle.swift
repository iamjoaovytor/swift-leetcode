// MARK: - Linked List Cycle
// Link: https://leetcode.com/problems/linked-list-cycle/
// Dificuldade: Easy
//
// Dada a head de uma linked list, determine se a lista tem um ciclo.
// Um ciclo existe se um no pode ser alcancado novamente seguindo next.

// MARK: - Abordagem: Floyd's Cycle Detection (Tartaruga e Lebre)
// Usa dois ponteiros: slow (anda 1 passo) e fast (anda 2 passos).
// Se ha ciclo, fast eventualmente alcanca slow dentro do ciclo.
// Se nao ha ciclo, fast chega ao nil.
//
// Por que funciona? Dentro do ciclo, fast se aproxima de slow
// 1 passo por iteracao (distancia diminui em 1 a cada passo).
//
// Exemplo com ciclo:
// 1 -> 2 -> 3 -> 4
//           ^    |
//           |____|
// slow: 1, 2, 3, 4, 3
// fast: 1, 3, 3! -> encontrou (slow == fast no no 3)

// MARK: - Node
class ListNode {
    var val: Int
    var next: ListNode?
    init(_ val: Int) { self.val = val }
}

// MARK: - Complexidade
// Tempo: O(n) - fast percorre no maximo 2 voltas do ciclo
// Espaco: O(1) - so dois ponteiros!
// (Alternativa com Set seria O(n) espaco)

// MARK: - Solucao
func hasCycle(_ head: ListNode?) -> Bool {
    var slow = head
    var fast = head

    while fast != nil && fast?.next != nil {
        slow = slow?.next          // 1 passo
        fast = fast?.next?.next    // 2 passos

        if slow === fast {         // === compara referencia (identidade)
            return true
        }
    }

    return false
}

// MARK: - Testes
// Lista com ciclo: 1 -> 2 -> 3 -> 4 -> 2 (volta para o 2)
let n1 = ListNode(1)
let n2 = ListNode(2)
let n3 = ListNode(3)
let n4 = ListNode(4)
n1.next = n2; n2.next = n3; n3.next = n4; n4.next = n2
assert(hasCycle(n1) == true)

// Lista sem ciclo: 1 -> 2 -> 3
let a1 = ListNode(1)
let a2 = ListNode(2)
let a3 = ListNode(3)
a1.next = a2; a2.next = a3
assert(hasCycle(a1) == false)

// Lista vazia
assert(hasCycle(nil) == false)

print("Linked List Cycle: todos os testes passaram!")

# Two Pointers (Dois Ponteiros)

## Ideia
Usar dois ponteiros que se movem pelo array para resolver o problema sem loops aninhados.

## Variantes

### 1. Ponteiros opostos (inicio e fim)
Comecam nas extremidades e se movem em direcao ao centro.

```
[1, 2, 3, 4, 5]
 ^              ^
 left         right
```

**Quando usar:** array ordenado, palindromos, two sum em array ordenado, container with most water.

### 2. Ponteiros mesma direcao (slow/fast)
Ambos comecam no inicio, um avanca mais rapido.

```
[1, 1, 2, 2, 3]
 ^  ^
 s  f
```

**Quando usar:** remover duplicados, linked list cycle, merge sorted arrays.

## Template

```swift
// Ponteiros opostos
func twoPointerOpposite(_ nums: [Int]) {
    var left = 0
    var right = nums.count - 1

    while left < right {
        // logica aqui
        if /* condicao */ {
            left += 1
        } else {
            right -= 1
        }
    }
}

// Ponteiros mesma direcao
func twoPointerSameDirection(_ nums: [Int]) {
    var slow = 0
    for fast in 0..<nums.count {
        if /* condicao */ {
            // swap ou atribuicao
            slow += 1
        }
    }
}
```

## Complexidade tipica
- Tempo: O(n)
- Espaco: O(1)

## Problemas classicos
- Valid Palindrome (Easy)
- Two Sum II - Input Array Is Sorted (Medium)
- 3Sum (Medium)
- Container With Most Water (Medium)
- Trapping Rain Water (Hard)

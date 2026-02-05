# Binary Search (Busca Binaria)

## Ideia
Dividir o espaco de busca pela metade a cada passo. Requer que o espaco tenha alguma
propriedade monotonica (geralmente ordenado).

## Template basico

```swift
func binarySearch(_ nums: [Int], _ target: Int) -> Int {
    var left = 0
    var right = nums.count - 1

    while left <= right {
        let mid = left + (right - left) / 2  // evita overflow
        if nums[mid] == target {
            return mid
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    return -1
}
```

## Variante: busca por condicao
Muitos problemas nao pedem "achar X no array", mas sim "achar o menor/maior valor
que satisfaz uma condicao". O template muda sutilmente:

```swift
// Achar o MENOR valor que satisfaz a condicao
func lowerBound(_ nums: [Int], condition: (Int) -> Bool) -> Int {
    var left = 0
    var right = nums.count

    while left < right {
        let mid = left + (right - left) / 2
        if condition(nums[mid]) {
            right = mid       // pode ser a resposta, mas tenta menor
        } else {
            left = mid + 1    // muito pequeno, vai pra direita
        }
    }
    return left
}
```

## Dica crucial: left <= right vs left < right
- `left <= right`: busca exata, espaco pode ter 0 elementos
- `left < right`: busca por condicao, left converge para a resposta

## Complexidade tipica
- Tempo: O(log n)
- Espaco: O(1)

## Problemas classicos
- Binary Search (Easy)
- Search a 2D Matrix (Medium)
- Koko Eating Bananas (Medium)
- Search in Rotated Sorted Array (Medium)
- Find Minimum in Rotated Sorted Array (Medium)
- Median of Two Sorted Arrays (Hard)

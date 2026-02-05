# Sliding Window (Janela Deslizante)

## Ideia
Manter uma "janela" sobre uma parte contígua do array/string e deslizar ela para a direita.
Em vez de recalcular tudo do zero, atualiza apenas o que entra e sai da janela.

## Variantes

### 1. Janela de tamanho fixo
A janela sempre tem tamanho K.

```
[1, 3, 2, 6, 1, 4]     k=3
 [-----]                 soma = 6
    [-----]              soma = 11
       [-----]           soma = 9
```

### 2. Janela de tamanho variavel
A janela expande (right++) e contrai (left++) com base em alguma condicao.

```
"abcabcbb"
 [--]        abc -> sem repeticao, expande
 [---]       abca -> 'a' repete, contrai
  [--]       bca -> ok, expande
```

## Template

```swift
// Janela de tamanho fixo
func fixedWindow(_ nums: [Int], k: Int) -> Int {
    var windowSum = nums[0..<k].reduce(0, +)
    var maxSum = windowSum

    for i in k..<nums.count {
        windowSum += nums[i] - nums[i - k]  // entra um, sai outro
        maxSum = max(maxSum, windowSum)
    }
    return maxSum
}

// Janela de tamanho variavel
func variableWindow(_ s: String) -> Int {
    let chars = Array(s)
    var left = 0
    var window: [Character: Int] = [:]  // frequencia na janela
    var result = 0

    for right in 0..<chars.count {
        window[chars[right], default: 0] += 1

        while /* janela invalida */ {
            window[chars[left], default: 0] -= 1
            if window[chars[left]] == 0 { window.removeValue(forKey: chars[left]) }
            left += 1
        }

        result = max(result, right - left + 1)
    }
    return result
}
```

## Complexidade tipica
- Tempo: O(n) - cada elemento entra e sai da janela no maximo uma vez
- Espaco: O(k) ou O(1) dependendo do problema

## Problemas classicos
- Best Time to Buy and Sell Stock (Easy)
- Longest Substring Without Repeating Characters (Medium)
- Longest Repeating Character Replacement (Medium)
- Minimum Window Substring (Hard)

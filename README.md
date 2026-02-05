# LeetCode Study Guide - Swift

Guia de estudo para LeetCode usando Swift. Inclui implementacoes de estruturas de dados,
explicacoes de padroes de resolucao e problemas classicos resolvidos.

## Como Estudar

1. **Leia a estrutura de dados** em `DataStructures/` para entender a implementacao
2. **Leia o padrao** em `Patterns/` para entender a tecnica de resolucao
3. **Resolva o problema** antes de olhar a solucao em `Problems/`
4. **Compare** sua solucao com a do guia e analise complexidade

## Roadmap

| Fase | Tema | Estrutura | Problemas | Status |
|------|------|-----------|-----------|--------|
| 1 | Arrays & Hashing | `Array`, `Dictionary`, `Set` | Two Sum, Contains Duplicate, Group Anagrams, Top K Frequent | |
| 2 | Two Pointers | `Array` | Valid Palindrome, Two Sum II, 3Sum, Container With Most Water | |
| 3 | Sliding Window | `Array`, `Dictionary` | Best Time to Buy/Sell Stock, Longest Substring Without Repeating | |
| 4 | Stack | `Stack` | Valid Parentheses, Min Stack, Daily Temperatures, Evaluate RPN | |
| 5 | Binary Search | `Array` | Binary Search, Search Rotated Array, Find Min Rotated | |
| 6 | Linked List | `LinkedList` | Reverse Linked List, Merge Two Lists, Linked List Cycle, Reorder List | |
| 7 | Trees | `BinaryTree` | Invert Tree, Max Depth, Same Tree, Level Order, Validate BST | |
| 8 | Heap / Priority Queue | `Heap` | Kth Largest Element, Last Stone Weight, K Closest Points | |
| 9 | Graphs | `Graph` | Number of Islands, Clone Graph, Course Schedule, Pacific Atlantic | |
| 10 | Dynamic Programming | -- | Climbing Stairs, Coin Change, Longest Common Subsequence, House Robber | |
| 11 | Backtracking | -- | Subsets, Permutations, Combination Sum, N-Queens | |
| 12 | Greedy | -- | Jump Game, Merge Intervals, Gas Station | |

## Complexidade - Cheat Sheet

| Notacao | Nome | Exemplo |
|---------|------|---------|
| O(1) | Constante | Acesso a array por indice |
| O(log n) | Logaritmica | Binary search |
| O(n) | Linear | Loop simples |
| O(n log n) | Linearitmica | Sorting otimo (merge sort) |
| O(n^2) | Quadratica | Loop duplo aninhado |
| O(2^n) | Exponencial | Subsets, backtracking |
| O(n!) | Fatorial | Permutacoes |

## Estrutura de Cada Problema

```swift
// MARK: - Problema
// Link: https://leetcode.com/problems/...
// Dificuldade: Easy/Medium/Hard

// MARK: - Abordagem
// Explicacao da estrategia em portugues

// MARK: - Complexidade
// Tempo: O(...)
// Espaco: O(...)

// MARK: - Solucao
func solution(...) -> ... { }

// MARK: - Testes
assert(solution(...) == expected)
```

## Como Executar

Cada arquivo `.swift` pode ser executado diretamente:

```bash
swift Problems/01-ArraysAndHashing/TwoSum.swift
```

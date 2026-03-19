# Two Pointers

## Concept
Use two pointers that move through the array to solve the problem without nested loops.

## Variants

### 1. Opposite pointers (start and end)
Start at the extremes and move toward the center.

```
[1, 2, 3, 4, 5]
 ^              ^
 left         right
```

**When to use:** sorted array, palindromes, two sum on sorted array, container with most water.

### 2. Same-direction pointers (slow/fast)
Both start at the beginning, one advances faster.

```
[1, 1, 2, 2, 3]
 ^  ^
 s  f
```

**When to use:** remove duplicates, linked list cycle, merge sorted arrays.

## Template

```swift
// Opposite pointers
func twoPointerOpposite(_ nums: [Int]) {
    var left = 0
    var right = nums.count - 1

    while left < right {
        // logic here
        if /* condition */ {
            left += 1
        } else {
            right -= 1
        }
    }
}

// Same-direction pointers
func twoPointerSameDirection(_ nums: [Int]) {
    var slow = 0
    for fast in 0..<nums.count {
        if /* condition */ {
            // swap or assign
            slow += 1
        }
    }
}
```

## Typical complexity
- Time: O(n)
- Space: O(1)

## Classic problems
- Valid Palindrome (Easy)
- Two Sum II - Input Array Is Sorted (Medium)
- 3Sum (Medium)
- Container With Most Water (Medium)
- Trapping Rain Water (Hard)

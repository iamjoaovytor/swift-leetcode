# Sliding Window

## Concept
Maintain a "window" over a contiguous portion of the array/string and slide it to the right.
Instead of recalculating everything from scratch, only update what enters and exits the window.

## Variants

### 1. Fixed-size window
The window always has size K.

```
[1, 3, 2, 6, 1, 4]     k=3
 [-----]                 sum = 6
    [-----]              sum = 11
       [-----]           sum = 9
```

### 2. Variable-size window
The window expands (right++) and contracts (left++) based on some condition.

```
"abcabcbb"
 [--]        abc -> no repeats, expand
 [---]       abca -> 'a' repeats, contract
  [--]       bca -> ok, expand
```

## Template

```swift
// Fixed-size window
func fixedWindow(_ nums: [Int], k: Int) -> Int {
    var windowSum = nums[0..<k].reduce(0, +)
    var maxSum = windowSum

    for i in k..<nums.count {
        windowSum += nums[i] - nums[i - k]  // one enters, one exits
        maxSum = max(maxSum, windowSum)
    }
    return maxSum
}

// Variable-size window
func variableWindow(_ s: String) -> Int {
    let chars = Array(s)
    var left = 0
    var window: [Character: Int] = [:]  // frequency in window
    var result = 0

    for right in 0..<chars.count {
        window[chars[right], default: 0] += 1

        while /* window is invalid */ {
            window[chars[left], default: 0] -= 1
            if window[chars[left]] == 0 { window.removeValue(forKey: chars[left]) }
            left += 1
        }

        result = max(result, right - left + 1)
    }
    return result
}
```

## Typical complexity
- Time: O(n) - each element enters and exits the window at most once
- Space: O(k) or O(1) depending on the problem

## Classic problems
- Best Time to Buy and Sell Stock (Easy)
- Longest Substring Without Repeating Characters (Medium)
- Longest Repeating Character Replacement (Medium)
- Minimum Window Substring (Hard)

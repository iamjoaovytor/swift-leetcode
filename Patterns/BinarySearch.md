# Binary Search

## Concept
Halve the search space at each step. Requires the space to have some
monotonic property (usually sorted).

## Basic template

```swift
func binarySearch(_ nums: [Int], _ target: Int) -> Int {
    var left = 0
    var right = nums.count - 1

    while left <= right {
        let mid = left + (right - left) / 2  // avoids overflow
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

## Variant: condition-based search
Many problems don't ask to "find X in the array", but rather "find the
smallest/largest value that satisfies a condition". The template changes subtly:

```swift
// Find the SMALLEST value that satisfies the condition
func lowerBound(_ nums: [Int], condition: (Int) -> Bool) -> Int {
    var left = 0
    var right = nums.count

    while left < right {
        let mid = left + (right - left) / 2
        if condition(nums[mid]) {
            right = mid       // could be the answer, but try smaller
        } else {
            left = mid + 1    // too small, go right
        }
    }
    return left
}
```

## Crucial tip: left <= right vs left < right
- `left <= right`: exact search, space can have 0 elements
- `left < right`: condition search, left converges to the answer

## Typical complexity
- Time: O(log n)
- Space: O(1)

## Classic problems
- Binary Search (Easy)
- Search a 2D Matrix (Medium)
- Koko Eating Bananas (Medium)
- Search in Rotated Sorted Array (Medium)
- Find Minimum in Rotated Sorted Array (Medium)
- Median of Two Sorted Arrays (Hard)

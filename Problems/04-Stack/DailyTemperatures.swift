// MARK: - Daily Temperatures
// Link: https://leetcode.com/problems/daily-temperatures/
// Difficulty: Medium
//
// Given an array of daily temperatures, return an array where answer[i]
// is the number of days until a warmer temperature. If none, 0.

// MARK: - Approach: Monotonic Stack
// Monotonic decreasing stack: keeps indices of temperatures in decreasing order.
// When we find a temperature greater than the stack top, pop and
// calculate the day difference.
//
// Example: [73, 74, 75, 71, 69, 72, 76, 73]
//
// i=0 (73): stack empty -> push 0. Stack: [0]
// i=1 (74): 74 > 73 -> pop 0, answer[0]=1-0=1. Push 1. Stack: [1]
// i=2 (75): 75 > 74 -> pop 1, answer[1]=2-1=1. Push 2. Stack: [2]
// i=3 (71): 71 < 75 -> push 3. Stack: [2, 3]
// i=4 (69): 69 < 71 -> push 4. Stack: [2, 3, 4]
// i=5 (72): 72 > 69 -> pop 4, answer[4]=5-4=1
//           72 > 71 -> pop 3, answer[3]=5-3=2. Push 5. Stack: [2, 5]
// i=6 (76): 76 > 72 -> pop 5, answer[5]=6-5=1
//           76 > 75 -> pop 2, answer[2]=6-2=4. Push 6. Stack: [6]
// i=7 (73): 73 < 76 -> push 7. Stack: [6, 7]
// Answer: [1, 1, 4, 2, 1, 1, 0, 0]

// MARK: - Complexity
// Time: O(n) - each index is pushed and popped at most once
// Space: O(n) for the stack

// MARK: - Solution
func dailyTemperatures(_ temperatures: [Int]) -> [Int] {
    var answer = Array(repeating: 0, count: temperatures.count)
    var stack: [Int] = [] // indices

    for i in 0..<temperatures.count {
        // While the current temperature is greater than the stack top
        while let top = stack.last, temperatures[i] > temperatures[top] {
            stack.removeLast()
            answer[top] = i - top
        }
        stack.append(i)
    }

    return answer
}

// MARK: - Tests
assert(dailyTemperatures([73,74,75,71,69,72,76,73]) == [1,1,4,2,1,1,0,0])
assert(dailyTemperatures([30,40,50,60]) == [1,1,1,0])
assert(dailyTemperatures([30,60,90]) == [1,1,0])

print("Daily Temperatures: all tests passed!")

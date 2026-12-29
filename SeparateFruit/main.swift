/*
 
 Write a function sort (_ fruit:
 [String]) > Int that accepts an array
 containing only "a" (apple) and "o" (orange), and returns the minimum number of steps needed to put all apples before all oranges.
 In one step, you may swap two adjacent fruits. Return o if the array is already in order (or empty).
 For example, I'o', 'a', 'a'] takes two steps: swap the first two fruits, then swap the last two fruits.
 Examples
 Input
 ["o", "a"]
 ["a", "o", "a"]
 ["o", "a", "a"]
 ["o", "o", "a"]
 ["o", "a", "o", "a"]
 
 */

import Foundation

func sortFruit(_ fruit: [String]) -> Int {
    var orangesSeen = 0
    var steps = 0

    for item in fruit {
        switch item {
        case "o":
            // Step 1: Count the oranges seen so far.
            orangesSeen += 1
        case "a":
            // Step 2: Each apple must pass every orange before it.
            steps += orangesSeen
        default:
            // Step 3: Anything else is invalid.
            return -1
        }
    }

    // Sorted or empty input never adds a step, so this is 0.
    return steps
}

// --- Do not modify below this line ---
if let line = readLine() {
    // Cleans brackets, quotes, and commas
    let cleaned = line.replacingOccurrences(of: "[", with: "")
                      .replacingOccurrences(of: "]", with: "")
                      .replacingOccurrences(of: "\"", with: "")
                      .replacingOccurrences(of: "'", with: "")
                      .replacingOccurrences(of: ",", with: " ")

    let fruit = cleaned.split(separator: " ").map { String($0) }
    print(sortFruit(fruit))
} else {
    print(sortFruit([]))
}

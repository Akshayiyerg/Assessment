# iOS Screening Assessment

Swift solutions to two problems, built as command line tools.

## Project structure

    Assessment/
    ├── Assessment.xcodeproj
    ├── ClockAngle/
    │   └── main.swift
    ├── SeparateFruit/
    │   └── main.swift
    └── README.md

## Problems

### 1. Clock Angle
Returns the smaller angle between the hour and minute hands
for a 24-hour time.

- Approach: convert both hands to degrees from 12, take the
  difference, and return the smaller of that and 360 minus it.
- Complexity: O(1) time, O(1) space

### 2. Separate Fruit
Returns the minimum number of adjacent swaps needed to put all
apples ("a") before all oranges ("o").

- Approach: each apple must pass every orange before it, so
  count the oranges seen and add that count at each apple.
- Complexity: O(n) time, O(1) extra space

## Local setup
Requires macOS with Xcode installed.

### Run in Xcode
1. Open Assessment.xcodeproj.
2. Select the ClockAngle or SeparateFruit scheme.
3. Press Cmd + R, type the input in the console, press Return.

### Run in Terminal
From the repository's root folder:

    echo "3 30" | swift ClockAngle/main.swift
    echo "o a o a" | swift SeparateFruit/main.swift

Expected output: 75 and 3

## Test cases

| Problem        | Input   | Output |
|----------------|---------|--------|
| Clock Angle    | 12 0    | 0      |
| Clock Angle    | 15 45   | 157.5  |
| Clock Angle    | 24 0    | -1     |
| Separate Fruit | o a a   | 2      |
| Separate Fruit | a a o o | 0      |
| Separate Fruit | o b a   | -1     |

## Known limitations
- Invalid input returns -1, because the starter code does not
  support throwing functions.
- Non-numeric clock input is dropped by the starter code before
  it reaches clockAngle.

## AI usage
Claude, for solution suggestions and documentation.

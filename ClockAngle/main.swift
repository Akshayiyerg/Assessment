/*
 
 
 Write a function or program that calculates the smaller angle, in degrees, between the hour and minute hands of an analog clock for a given time in 24-hour format.
 The minute hand moves 6 degrees per minute. The hour hand moves 30 degrees per hour and also advances as the minutes pass: its position is 30 x (hour mod 12) + 0.5 x minute degrees clockwise from 12. The answer is the smaller of the two angles between the hands, so it is always between 0 and 180 degrees.
 Input: Two integers, hour and minute, where 0 ≤ hour ≤ 23 and 0 ≤ minute ≤ 59.
 Output: The smaller angle in degrees. A fractional result may be required.
 
 
 Examples:
 • 12 0→0
 • 330→75
 • 15 45→157.5
 
 
 */

import Foundation


func clockAngle(hour: Int, minute: Int) -> Double {
    
    //Step1: Reject invalid cases
    
    guard (0...23).contains(hour), (0...59).contains(minute) else {
        return -1.0
    }
    
    //Step2: Cal hour hand angle
    let hourAngle = 30.0 * Double(hour % 12) + 0.5 * Double(minute)
    
    //Step3: Cal Min hand angle
    let minuteAngle = 6.0 * Double(minute)
    
    // Step 4: The two angles add up to 360, so return the smaller.
        let difference = abs(hourAngle - minuteAngle)
        return min(difference, 360 - difference)
    }

    // --- Do not modify below this line ---
    if let line = readLine() {
        let parts = line.split(separator: " ").compactMap { Int($0) }
        if parts.count >= 2 {
            let result = clockAngle(hour: parts[0], minute: parts[1])
            // Formats whole numbers without ".0" and keeps decimals
            if result.truncatingRemainder(dividingBy: 1) == 0 {
                print(Int(result))
            } else {
                print(result)
            }
        }
 }

//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 08/12/2026.
//

import Foundation

public struct DoseTime: Hashable, Comparable, Codable, Sendable, CustomStringConvertible {
    public let hour: Int
    public let minute: Int

    public init(hour: Int, minute: Int) throws(ScheduleParseError) {
        guard (0...23).contains(hour), (0...59).contains(minute) else {
            throw ScheduleParseError.invalidTime(hour: hour, minute: minute)
        }
        self.hour = hour
        self.minute = minute
    }

    /// For values the code already knows are valid, such as the constants below.
    init(validHour hour: Int, minute: Int) {
        self.hour = hour
        self.minute = minute
    }

    public static func < (lhs: DoseTime, rhs: DoseTime) -> Bool {
        (lhs.hour, lhs.minute) < (rhs.hour, rhs.minute)
    }

    public var description: String {
        minute < 10 ? "\(hour):0\(minute)" : "\(hour):\(minute)"
    }

    public static let morning = DoseTime(validHour: 8, minute: 0)
    public static let noon = DoseTime(validHour: 12, minute: 0)
    public static let evening = DoseTime(validHour: 20, minute: 0)
    public static let bedtime = DoseTime(validHour: 22, minute: 0)
}

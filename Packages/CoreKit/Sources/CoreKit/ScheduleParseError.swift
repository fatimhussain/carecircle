//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 08/12/2026.
//

import Foundation

public enum ScheduleParseError: Error, Equatable, Sendable {
    case unrecognisedFormat(String)
    case invalidTime(hour: Int, minute: Int)
    case wrongNumberOfTimes(expected: Int, found: Int)
    case invalidInterval(hours: Int)
}

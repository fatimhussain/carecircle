//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 08/12/2026.
//

import Foundation

public struct DoseSchedule: Hashable, Codable, Sendable {
    /// Always sorted, never duplicated.
    public private(set) var times: [DoseTime]

    public var dosesPerDay: Int { times.count }

    public init(times: [DoseTime]) {
        self.times = Array(Set(times)).sorted()
    }
}

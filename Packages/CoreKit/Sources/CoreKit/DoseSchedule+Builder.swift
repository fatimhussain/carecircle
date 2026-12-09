//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 09/12/2026.
//

@resultBuilder
public enum DoseTimesBuilder {
    public static func buildExpression(_ time: DoseTime) -> [DoseTime] { [time] }
    public static func buildBlock(_ parts: [DoseTime]...) -> [DoseTime] { parts.flatMap { $0 } }
    public static func buildOptional(_ part: [DoseTime]?) -> [DoseTime] { part ?? [] }
    public static func buildEither(first part: [DoseTime]) -> [DoseTime] { part }
    public static func buildEither(second part: [DoseTime]) -> [DoseTime] { part }
    public static func buildArray(_ parts: [[DoseTime]]) -> [DoseTime] { parts.flatMap { $0 } }
}

extension DoseSchedule {
    public init(@DoseTimesBuilder _ times: () -> [DoseTime]) {
        self.init(times: times())
    }
}

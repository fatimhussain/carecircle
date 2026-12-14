//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 09/12/2026.
//

import Foundation

extension DoseSchedule {
    public static func parse(_ text: String) throws(ScheduleParseError) -> DoseSchedule {
        let input = text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        // "twice daily at 8:00 and 20:00"
        let timesPerDay = /(once|twice|three times|four times|(\d+) times) (?:daily|a day|per day) at (.+)/
        if let match = input.wholeMatch(of: timesPerDay) {
            let expected: Int =
                switch match.output.1 {
                case "once": 1
                case "twice": 2
                case "three times": 3
                case "four times": 4
                default: Int(match.output.2 ?? "") ?? 0
                }

            var times: [DoseTime] = []
            for timeMatch in match.output.3.matches(of: /(\d{1,2}):(\d{2})/) {
                guard let hour = Int(timeMatch.output.1), let minute = Int(timeMatch.output.2) else {
                    throw ScheduleParseError.unrecognisedFormat(text)
                }
                times.append(try DoseTime(hour: hour, minute: minute))
            }

            guard expected > 0, times.count == expected else {
                throw ScheduleParseError.wrongNumberOfTimes(expected: expected, found: times.count)
            }
            return DoseSchedule(times: times)
        }

        // "every 8 hours" or "every 12 hours starting at 7:30"
        let everyHours = /every (\d{1,2}) hours?(?: starting at (\d{1,2}):(\d{2}))?/
        if let match = input.wholeMatch(of: everyHours) {
            let interval = Int(match.output.1) ?? 0
            guard interval > 0, 24 % interval == 0 else {
                throw ScheduleParseError.invalidInterval(hours: interval)
            }

            let start: DoseTime =
                if let hourText = match.output.2,
                    let minuteText = match.output.3,
                    let hour = Int(hourText),
                    let minute = Int(minuteText)
                {
                    try DoseTime(hour: hour, minute: minute)
                } else {
                    .morning
                }

            let times = (0..<(24 / interval)).map { step in
                let minutes = (start.hour * 60 + start.minute + step * interval * 60) % (24 * 60)
                return DoseTime(validHour: minutes / 60, minute: minutes % 60)
            }
            return DoseSchedule(times: times)
        }

        throw ScheduleParseError.unrecognisedFormat(text)
    }

    /// Convenience for places that only care whether parsing worked.
    public init?(parsing text: String) {
        guard let schedule = try? DoseSchedule.parse(text) else { return nil }
        self = schedule
    }
}

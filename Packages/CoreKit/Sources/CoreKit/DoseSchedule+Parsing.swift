import Foundation

extension DoseSchedule {
    /// Parses phrases such as "twice daily at 8:00 and 20:00" or "every 8 hours starting at 6:00".
    public static func parse(_ text: String) throws(ScheduleParseError) -> DoseSchedule {
        let input = text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        if let schedule = try parseTimesPerDay(input, original: text) {
            return schedule
        }
        if let schedule = try parseEveryHours(input) {
            return schedule
        }
        throw ScheduleParseError.unrecognisedFormat(text)
    }

    /// Convenience for places that only care whether parsing worked.
    public init?(parsing text: String) {
        guard let schedule = try? DoseSchedule.parse(text) else { return nil }
        self = schedule
    }

    // MARK: - Phrase shapes

    /// "twice daily at 8:00 and 20:00". Returns nil when the phrase has a different shape.
    private static func parseTimesPerDay(
        _ input: String,
        original: String
    ) throws(ScheduleParseError) -> DoseSchedule? {
        let pattern = /(once|twice|three times|four times|(\d+) times) (?:daily|a day|per day) at (.+)/
        guard let match = input.wholeMatch(of: pattern) else { return nil }

        let expected = dosesPerDay(word: match.output.1, number: match.output.2)
        let times = try parseTimes(in: match.output.3, original: original)

        guard expected > 0, times.count == expected else {
            throw ScheduleParseError.wrongNumberOfTimes(expected: expected, found: times.count)
        }
        return DoseSchedule(times: times)
    }

    /// "every 8 hours" or "every 12 hours starting at 7:30". Returns nil when the phrase has a different shape.
    private static func parseEveryHours(_ input: String) throws(ScheduleParseError) -> DoseSchedule? {
        let pattern = /every (\d{1,2}) hours?(?: starting at (\d{1,2}):(\d{2}))?/
        guard let match = input.wholeMatch(of: pattern) else { return nil }

        let interval = Int(match.output.1) ?? 0
        guard interval > 0, 24 % interval == 0 else {
            throw ScheduleParseError.invalidInterval(hours: interval)
        }

        let start = try startTime(hour: match.output.2, minute: match.output.3)
        let times = (0..<(24 / interval)).map { step in
            let minutes = (start.hour * 60 + start.minute + step * interval * 60) % (24 * 60)
            return DoseTime(validHour: minutes / 60, minute: minutes % 60)
        }
        return DoseSchedule(times: times)
    }

    // MARK: - Small helpers

    private static func dosesPerDay(word: Substring, number: Substring?) -> Int {
        switch word {
        case "once": 1
        case "twice": 2
        case "three times": 3
        case "four times": 4
        default: Int(number ?? "") ?? 0
        }
    }

    private static func parseTimes(
        in text: Substring,
        original: String
    ) throws(ScheduleParseError) -> [DoseTime] {
        var times: [DoseTime] = []
        for timeMatch in text.matches(of: /(\d{1,2}):(\d{2})/) {
            guard let hour = Int(timeMatch.output.1), let minute = Int(timeMatch.output.2) else {
                throw ScheduleParseError.unrecognisedFormat(original)
            }
            times.append(try DoseTime(hour: hour, minute: minute))
        }
        return times
    }

    private static func startTime(hour: Substring?, minute: Substring?) throws(ScheduleParseError) -> DoseTime {
        guard let hour, let minute, let hourValue = Int(hour), let minuteValue = Int(minute) else {
            return .morning
        }
        return try DoseTime(hour: hourValue, minute: minuteValue)
    }
}

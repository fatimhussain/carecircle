//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 09/12/2026.
//

import Testing

@testable import CoreKit

@Suite("Dose schedule parsing")
struct DoseScheduleParsingTests {

    @Test(
        "Reads valid phrases",
        arguments: [
            ("once daily at 9:00", ["9:00"]),
            ("twice daily at 8:00 and 20:00", ["8:00", "20:00"]),
            ("Three times a day at 8:00, 14:00 and 20:00", ["8:00", "14:00", "20:00"]),
            ("  TWICE DAILY AT 20:00 AND 8:00  ", ["8:00", "20:00"]),
            ("every 8 hours", ["0:00", "8:00", "16:00"]),
            ("every 12 hours starting at 7:30", ["7:30", "19:30"]),
        ])
    func readsValidPhrases(text: String, expected: [String]) throws {
        let schedule = try DoseSchedule.parse(text)
        #expect(schedule.times.map(\.description) == expected)
    }

    @Test(
        "Rejects invalid phrases with the right error",
        arguments: [
            ("banana", ScheduleParseError.unrecognisedFormat("banana")),
            ("twice daily at 8:00", ScheduleParseError.wrongNumberOfTimes(expected: 2, found: 1)),
            ("once daily at 25:00", ScheduleParseError.invalidTime(hour: 25, minute: 0)),
            ("every 7 hours", ScheduleParseError.invalidInterval(hours: 7)),
        ])
    func rejectsInvalidPhrases(text: String, expected: ScheduleParseError) {
        #expect(throws: expected) {
            try DoseSchedule.parse(text)
        }
    }

    @Test func failableInitReturnsNilForNonsense() {
        #expect(DoseSchedule(parsing: "banana") == nil)
        #expect(DoseSchedule(parsing: "once daily at 9:00")?.dosesPerDay == 1)
    }

    @Test func builderSortsAndRemovesDuplicates() {
        let withLunch = true
        let schedule = DoseSchedule {
            DoseTime.evening
            DoseTime.morning
            if withLunch { DoseTime.noon }
            DoseTime.morning
        }
        #expect(schedule.times == [.morning, .noon, .evening])
    }
}

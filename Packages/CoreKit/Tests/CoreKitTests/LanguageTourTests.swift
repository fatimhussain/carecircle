//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 09/12/2026.
//

import Foundation
import Testing

@testable import CoreKit

protocol ReminderFormatting {
    func text(for medication: Medication, at time: DoseTime) -> String
}

struct ShortFormatter: ReminderFormatting {
    func text(for medication: Medication, at time: DoseTime) -> String {
        "\(medication.name) at \(time)"
    }
}

struct FriendlyFormatter: ReminderFormatting {
    func text(for medication: Medication, at time: DoseTime) -> String {
        "Time for \(medication.name) (\(medication.strength)) at \(time)"
    }
}

// `some`: one concrete type, hidden from the caller, known to the compiler. Fast, no boxing.
func makeDefaultFormatter() -> some ReminderFormatting { ShortFormatter() }

struct LanguageTourTests {
    let medication = Medication(
        recipientID: UUID(), name: "Metformin", strength: "500 mg",
        schedule: DoseSchedule { DoseTime.morning }
    )

    @Test func someHidesOneConcreteType() {
        #expect(makeDefaultFormatter().text(for: medication, at: .morning) == "Metformin at 8:00")
    }

    // `any`: a box that can hold different types at run time. Needed for mixed collections.
    @Test func anyHoldsDifferentTypes() {
        let formatters: [any ReminderFormatting] = [ShortFormatter(), FriendlyFormatter()]
        let texts = formatters.map { $0.text(for: medication, at: .evening) }
        #expect(texts == ["Metformin at 20:00", "Time for Metformin (500 mg) at 20:00"])
    }
}

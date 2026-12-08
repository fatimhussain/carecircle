//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 08/12/2026.
//

import Foundation

public struct Medication: Identifiable, Hashable, Codable, Sendable {
    public let id: UUID
    public let recipientID: CareRecipient.ID
    public var name: String
    /// Exactly as written on the label, for example "500 mg". The app never calculates doses.
    public var strength: String
    public var schedule: DoseSchedule
    public var notes: String?

    public init(
        id: UUID = UUID(),
        recipientID: CareRecipient.ID,
        name: String,
        strength: String,
        schedule: DoseSchedule,
        notes: String? = nil
    ) {
        self.id = id
        self.recipientID = recipientID
        self.name = name
        self.strength = strength
        self.schedule = schedule
        self.notes = notes
    }
}

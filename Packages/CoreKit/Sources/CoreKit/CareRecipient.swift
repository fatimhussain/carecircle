//
//  File.swift
//  CoreKit
//
//  Created by Fatima on 08/12/2026.
//

import Foundation

public struct CareRecipient: Identifiable, Hashable, Codable, Sendable {
    public let id: UUID
    public var name: String
    public var dateOfBirth: Date?
    public var allergies: [String]

    public init(id: UUID = UUID(), name: String, dateOfBirth: Date? = nil, allergies: [String] = []) {
        self.id = id
        self.name = name
        self.dateOfBirth = dateOfBirth
        self.allergies = allergies
    }
}

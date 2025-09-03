import Foundation
import SwiftUI

struct Task: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var description: String
    var priority: Priority
    var dueDate: Date?
    var status: Status

    enum Status: String, Codable {
        case pending
        case done
    }

    enum Priority: String, Codable, CaseIterable {
        case now = "NOW!"
        case high = "High"
        case med = "Med"
        case low = "Low"
    }
}

// Comparable conformance for Task.Priority (NOW! > High > Med > Low)
extension Task.Priority: Comparable {
    static let order: [Task.Priority] = [.now, .high, .med, .low]

    static func < (lhs: Task.Priority, rhs: Task.Priority) -> Bool {
        guard let lhsIndex = order.firstIndex(of: lhs),
              let rhsIndex = order.firstIndex(of: rhs) else { return false }
        return lhsIndex > rhsIndex // higher priorities come first when sorting ascending
    }
}

// Color mapping for priority
extension Task.Priority {
    var color: Color {
        switch self {
        case .now:  return .red
        case .high: return .orange
        case .med:  return .yellow
        case .low:  return .gray
        }
    }
}

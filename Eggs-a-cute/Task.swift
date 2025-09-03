import Foundation

struct Task: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var description: String
    var priority: Int
    var dueDate: Date?
    var status: Status

    enum Status: String, Codable {
        case pending
        case done
    }
}

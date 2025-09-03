import SwiftUI

class ExecutionModeBridge: ObservableObject {
    static let shared = ExecutionModeBridge()
    @Published var isActive = false
}

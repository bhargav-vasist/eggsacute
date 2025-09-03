import SwiftUI

struct ExecutionModeView: View {
    @ObservedObject var store: TaskStore
    @State private var showExitWarning = false

    var currentTask: Task? {
        store.tasks.filter { $0.status == .pending }
            .sorted { $0.priority > $1.priority }
            .first
    }

    var allTasksDone: Bool {
        store.tasks.allSatisfy { $0.status == .done }
    }

    func exitAndCloseWindow() {
        print("[DEBUG] Exit and close window called.")
        ExecutionWindowController.shared.closeWindow()
        ExecutionWindowController.destroySharedInstance()
    }

    var body: some View {
        Group {
            if let task = currentTask {
                VStack {
                    Spacer()
                    Text(task.description)
                        .font(.largeTitle)
                        .padding()
                    if let due = task.dueDate {
                        Text("Due: \(due.formatted(date: .abbreviated, time: .omitted))")
                            .foregroundColor(.secondary)
                            .padding(.bottom, 8)
                    }
                    Spacer()
                    Button("Mark as Done") {
                        store.markTaskDone(task)
                        if allTasksDone {
                            exitAndCloseWindow()
                        }
                    }
                    .keyboardShortcut(.defaultAction)
                    .padding()

                    Button("Exit Execution Mode") {
                        showExitWarning = true
                    }
                    .keyboardShortcut(.cancelAction)
                    .padding()
                    .alert("Exit Execution Mode?", isPresented: $showExitWarning) {
                        Button("Exit", role: .destructive) {
                            exitAndCloseWindow()
                        }
                        Button("Cancel", role: .cancel) {}
                    } message: {
                        Text("Are you sure you want to exit? Progress will be paused.")
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                VStack {
                    Spacer()
                    Text("All tasks completed!")
                        .font(.title)
                        .padding()
                    Spacer()
                    Button("Exit") { exitAndCloseWindow() }
                        .padding()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .background(Color(.windowBackgroundColor))
        .edgesIgnoringSafeArea(.all)
    }
}

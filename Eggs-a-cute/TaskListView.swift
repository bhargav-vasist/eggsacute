import SwiftUI

struct TaskListView: View {
    @StateObject var store = TaskStore()
    @State private var showAdd = false

    var body: some View {
        VStack {
            List {
                ForEach(store.tasks) { task in
                    HStack {
                        Text(task.description)
                        Spacer()
                        Text(task.status == .pending ? "Pending" : "Done")
                    }
                }
                .onDelete(perform: store.remove)
                .onMove(perform: store.move)
            }
            .frame(minHeight: 200)
            
            HStack {
                Button("Add Task") { showAdd = true }
                Spacer()
                Button("Execution Mode") {
                    ExecutionModeBridge.shared.isActive = true
                    ExecutionWindowController.shared.show()
                }
                .disabled(store.tasks.filter { $0.status == .pending }.isEmpty)
            }
            .padding()
        }
        .sheet(isPresented: $showAdd) { AddTaskView(store: store) }
    }
}

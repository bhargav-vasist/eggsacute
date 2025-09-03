import SwiftUI

struct TaskListView: View {
    @StateObject var store = TaskStore.shared
    @State private var showAdd = false

    var body: some View {
        VStack {
            List {
                ForEach(store.tasks) { task in
                    HStack {
                        Text(task.description)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        Text(task.priority.rawValue)
                            .foregroundColor(.white)
                            .padding(.vertical, 2)
                            .padding(.horizontal, 8)
                            .background(task.priority.color)
                            .cornerRadius(8)
                            .frame(width: 70, alignment: .center)

                        if let due = task.dueDate {
                            Text(due.formatted(date: .abbreviated, time: .omitted))
                                .frame(width: 100, alignment: .center)
                        } else {
                            Text("-")
                                .frame(width: 100, alignment: .center)
                        }
                        Text(task.status == .pending ? "Pending" : "Done")
                            .frame(width: 70, alignment: .center)
                    }
                }
                .onDelete(perform: store.remove)
            }
            .frame(minHeight: 200)

            HStack {
                Button("Add Task") { showAdd = true }
                Spacer()
                Button("Execution Mode") {
                    ExecutionWindowController.shared.show()
                }
                .disabled(store.tasks.filter { $0.status == .pending }.isEmpty)
            }
            .padding()
        }
        .sheet(isPresented: $showAdd) { AddTaskView(store: store) }
    }
}

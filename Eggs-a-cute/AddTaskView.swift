import SwiftUI

struct AddTaskView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var store: TaskStore

    @State var description = ""
    @State var priority: Task.Priority = .med
    @State var hasDueDate = false
    @State var dueDate = Date()

    var body: some View {
        VStack(spacing: 20) {
            TextField("Description", text: $description)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            PrioritySegmentedControl(selection: $priority)
                .padding(.vertical, 2)

            Toggle("Set Due Date", isOn: $hasDueDate)
            if hasDueDate {
                DatePicker("Deadline", selection: $dueDate, displayedComponents: .date)
                    .datePickerStyle(CompactDatePickerStyle())
            }

            Button("Save") {
                let task = Task(
                    description: description,
                    priority: priority,
                    dueDate: hasDueDate ? dueDate : nil,
                    status: .pending
                )
                store.add(task)
                presentationMode.wrappedValue.dismiss()
            }
            .disabled(description.trimmingCharacters(in: .whitespaces).isEmpty)
        }
        .padding(24)
        .frame(width: 350)
    }
}

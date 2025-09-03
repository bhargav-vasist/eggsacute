import SwiftUI

struct AddTaskView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var store: TaskStore
    @State var description = ""
    @State var priority = 1
    @State var dueDate = Date()
    
    var body: some View {
        Form {
            TextField("Description", text: $description)
            Stepper("Priority: \(priority)", value: $priority, in: 1...5)
            DatePicker("Due Date (optional)", selection: $dueDate, displayedComponents: .date)
            Button("Save") {
                let task = Task(description: description, priority: priority, dueDate: dueDate, status: .pending)
                store.add(task)
                presentationMode.wrappedValue.dismiss()
            }
        }
        .padding()
        .frame(width: 300)
    }
}

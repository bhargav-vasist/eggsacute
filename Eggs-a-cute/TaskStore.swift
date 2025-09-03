import Foundation
import Combine

class TaskStore: ObservableObject {
    static let shared = TaskStore()
    @Published var tasks: [Task] = []
    
    private let fileURL: URL = {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("tasks.json")
    }()
    
    init() {
        load()
    }
    
    func load() {
        guard let data = try? Data(contentsOf: fileURL) else { return }
        guard let decoded = try? JSONDecoder().decode([Task].self, from: data) else { return }
        tasks = decoded
    }
    
    func save() {
        guard let data = try? JSONEncoder().encode(tasks) else { return }
        try? data.write(to: fileURL)
    }
    
    func add(_ task: Task) {
        tasks.append(task)
        tasks.sort { $0.priority > $1.priority }
        save()
    }
    
    func update(_ task: Task) {
        if let i = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[i] = task
            tasks.sort { $0.priority > $1.priority }
            save()
        }
    }
    
    func remove(atOffsets offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
        save()
    }
    
    func move(from source: IndexSet, to destination: Int) {
        tasks.move(fromOffsets: source, toOffset: destination)
        save()
    }
    
    func markTaskDone(_ task: Task) {
        update(Task(id: task.id, description: task.description, priority: task.priority, dueDate: task.dueDate, status: .done))
    }
}

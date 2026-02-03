import Foundation
import CoreData

class TaskViewModel {

    private let context = CoreDataManager.shared.context
    private(set) var tasks: [TaskEntity] = []

    func fetchTasks() {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        tasks = (try? context.fetch(request)) ?? []
    }

    func addTask(title: String, desc: String) {
        let task = TaskEntity(context: context)
        task.id = UUID()
        task.title = title
        task.desc = desc

        CoreDataManager.shared.save()
        fetchTasks()
    }

    func numberOfRows() -> Int {
        tasks.count
    }

    func taskAt(index: Int) -> TaskEntity {
        tasks[index]
    }
}

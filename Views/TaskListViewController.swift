import UIKit

class TaskListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!

    let viewModel = TaskViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel.fetchTasks()
        tableView.reloadData()
    }

    @IBAction func addTapped(_ sender: Any) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "AddTaskViewController") as! AddTaskViewController
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension TaskListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows()
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let task = viewModel.taskAt(index: indexPath.row)
        cell.textLabel?.text = task.title
        cell.detailTextLabel?.text = task.desc
        return cell
    }
}

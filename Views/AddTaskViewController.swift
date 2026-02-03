//
//  AddTaskViewController.swift
//  Smart_Task
//
//  Created by Quang Vũ on 3/2/26.
//


import UIKit

class AddTaskViewController: UIViewController {

    @IBOutlet weak var titleField: UITextField!
    @IBOutlet weak var descField: UITextField!

    let viewModel = TaskViewModel()

    @IBAction func addTaskTapped(_ sender: Any) {
        guard let title = titleField.text, !title.isEmpty else { return }

        viewModel.addTask(
            title: title,
            desc: descField.text ?? ""
        )

        navigationController?.popViewController(animated: true)
    }
}

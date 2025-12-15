//
//  ViewController.swift
//  MiniLearning
//
//  Created by Macintosh Mac on 15/12/25.
//

import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var tableView: UITableView!
    
    @IBOutlet weak var filterButton: UIButton!
    
    let cell = "cell"

    let viewmodel = TopicListViewModel()
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        viewmodel.loadTopics()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }

    
    
    @IBAction func filterButton(_ sender: Any) {
        viewmodel.filter()
        filterButton.setTitle(viewmodel.currentFilter == .all ? "All" :
                            viewmodel.currentFilter == .completed ? "Completed" : "Pending",
                            for: .normal)
            tableView.reloadData()
        
    }
    
}




// MARK: - TableViewDataSource
extension ViewController : UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
        
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewmodel.filteredTopics.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cell) as? HomeTableViewCell else {
            return UITableViewCell()
        }
        
        let data = viewmodel.filteredTopics[indexPath.row]
        cell.titleLabel.text = data.title
        cell.descriptionLabel.text = data.description
        cell.isCompletedLabel.text = data.isCompleted ? "Completed" : "Pending"

        cell.contentView.layer.cornerRadius = 10
        cell.contentView.layer.masksToBounds = true
    
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let data = viewmodel.filteredTopics[indexPath.row]
        let vc = storyboard?.instantiateViewController(withIdentifier: "TopicDetailViewController") as! TopicDetailViewController
        vc.topic = data
        vc.onstatusUpdate = { [weak self] updateTopic in
            self?.viewmodel.update(updateTopic)
            
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
}


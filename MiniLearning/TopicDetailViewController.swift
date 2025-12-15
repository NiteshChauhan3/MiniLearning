//
//  TopicDetailViewController.swift
//  MiniLearning
//
//  Created by Macintosh Mac on 15/12/25.
//

import UIKit

class TopicDetailViewController: UIViewController {
    
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var statusButton: UIButton!
    
    var topic : Topic!
    
    var onstatusUpdate : ((Topic) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
    }
    
    
    func updateUI() {
        titleLabel.text = topic.title
        descriptionLabel.text = topic.description
        statusButton.setTitle(topic.isCompleted ? "Mark pending" : "Mark Completed", for: .normal)
    }
    

    @IBAction func statusButton(_ sender: Any) {
        topic.isCompleted.toggle()
        onstatusUpdate?(topic)
        updateUI()
        
    }
    
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

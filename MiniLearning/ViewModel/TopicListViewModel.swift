//
//  TopicListViewModel.swift
//  MiniLearning
//
//  Created by Macintosh Mac on 15/12/25.
//

enum TopicFilter {
    
    case all
    case completed
    case pending
}

import Foundation


class TopicListViewModel {
    
    private let storage = TopicStorage()
    private(set) var topics : [Topic] = []
    
    
    var filteredTopics : [Topic] = []
    
    var currentFilter: TopicFilter = .all
    
    func loadTopics()  {
        topics = storage.load()
        
        if topics.isEmpty {
            topics = [
             Topic(id: UUID(), title: "Item 1", description: "description 1", isCompleted: false),
             Topic(id: UUID(), title: "Item 2", description: "description 2", isCompleted: false)
            
            ]
            storage.save(topics)
            
        }
        filteredTopics = topics
        
    }
    
    func filter() {
        // Step 1: change filter
        switch currentFilter {
        case .all:
            currentFilter = .completed
        case .completed:
            currentFilter = .pending
        case .pending:
            currentFilter = .all
        }

        // Step 2: apply filter
        switch currentFilter {
        case .all:
            filteredTopics = topics
        case .completed:
            filteredTopics = topics.filter { $0.isCompleted }
        case .pending:
            filteredTopics = topics.filter { !$0.isCompleted }
        }
    }

    
    
    func update (_ topic : Topic) {
        
        if let index = topics.firstIndex(where: {$0.id == topic.id}) {
            topics[index] = topic
            storage.save(topics)
            filter()
        }
    }
    
    
    
    
}

//
//  TopicStorage.swift
//  MiniLearning
//
//  Created by Macintosh Mac on 15/12/25.
//

import Foundation


class TopicStorage {
    
    
    private let key = "topics_key"
    
    
    func save(_ topics:[Topic]) {
        let data = try? JSONEncoder().encode(topics)
        UserDefaults.standard.set(data, forKey: key)
    }
    
    func load() -> [Topic]{
        guard let data = UserDefaults.standard.data(forKey: key),
                let topics = try? JSONDecoder().decode([Topic].self, from: data) else {
            return[]
        }
        return topics
    }
    
    
}

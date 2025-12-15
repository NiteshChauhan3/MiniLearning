//
//  DataModel.swift
//  MiniLearning
//
//  Created by Macintosh Mac on 15/12/25.
//

import Foundation


struct Topic: Codable {
    let id : UUID
    let title : String
    let description : String
    var isCompleted : Bool
}

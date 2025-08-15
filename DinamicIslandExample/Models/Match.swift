//
//  Match.swift
//  ExampleDynamicIsland
//
//  Created by Jamerson Macedo on 15/08/25.
//

import Foundation
import ActivityKit
struct Team: Codable, Hashable {
    var name: String
    var image : String
    var score: Int
}
struct Match: Codable, Hashable {
    var homeTeam: Team
    var awayTeam: Team
    var league: String
}
struct MatchAttributes : ActivityAttributes{
    public struct ContentState: Codable, Hashable {
        var match: Match
    }
    // atributos estaticos
    var title : String
    var leagueImage : String
}

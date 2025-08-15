//
//  ScoreBoardBundle.swift
//  ScoreBoard
//
//  Created by Jamerson Macedo on 15/08/25.
//

import WidgetKit
import SwiftUI

@main
struct ScoreBoardBundle: WidgetBundle {
    var body: some Widget {
        ScoreBoard()
        ScoreBoardLiveActivity()
    }
}

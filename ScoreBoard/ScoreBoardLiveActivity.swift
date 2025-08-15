//
//  ScoreBoardLiveActivity.swift
//  ScoreBoard
//
//  Created by Jamerson Macedo on 15/08/25.
//

import ActivityKit
import WidgetKit
import SwiftUI
struct ScoreBoardLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: MatchAttributes.self) { context in
            // activity fica tipo nas notificações
          scoreBoard(for: context)
                .padding()
                .activityBackgroundTint(.green)
        } dynamicIsland: { context in
            DynamicIsland{
                DynamicIslandExpandedRegion(.leading) {
                    Image(context.state.match.homeTeam.image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 40, height: 40)
                        
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Image(context.state.match.awayTeam.image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 40, height: 40)
                        
                }
                DynamicIslandExpandedRegion(.center) {
                    HStack{
                        Text(context.state.match.homeTeam.name)
                        Group{
                            Text("\(context.state.match.homeTeam.score)")
                            Text("vs")
                            Text("\(context.state.match.awayTeam.score)")
                        }.font(.title3)
                        Text(context.state.match.awayTeam.name)
                    }
                    .font(.subheadline)
                    .bold()
                }
            } compactLeading: {
                // ao minimizar sera mostrado apenas a logo dos lados
                Image(context.state.match.homeTeam.image)
                    .resizable().aspectRatio(contentMode: .fit)
                    .frame(width: 20,height: 20)
            } compactTrailing: {
                Image(context.state.match.awayTeam.image)
                    .resizable().aspectRatio(contentMode: .fit)
                    .frame(width: 20,height: 20)
            } minimal: {
                Image(systemName: "soccerball.inverse")
            }
            
            
        }
    }
    private func scoreBoard(for context: ActivityViewContext<MatchAttributes>)->some View{
        VStack{
            HStack{
                teamView(context.state.match.homeTeam)
                VStack(spacing:4){
                    Image("laliga")
                        .resizable().aspectRatio(contentMode: .fit)
                        .frame(width: 30,height: 30)
                    HStack(spacing: 4){
                        Text("\(context.state.match.homeTeam.score)")
                        Text("vs")
                        Text("\(context.state.match.awayTeam.score)")
                    }
                    .font(.title2)
                    .bold()
                 
                }
                teamView(context.state.match.awayTeam)
            }
        }
    }
    private func teamView(_ team: Team) -> some View {
        VStack(spacing: 4){
            Image(team.image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 40,height: 40)
            Text(team.name)
                .font(.title3)
                .bold()
        }
    }
}


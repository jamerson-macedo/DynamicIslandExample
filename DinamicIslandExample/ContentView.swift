//
//  ContentView.swift
//  DinamicIslandExample
//
//  Created by Jamerson Macedo on 15/08/25.
//

import SwiftUI
import ActivityKit
struct ContentView: View {
    @State var homeTeam : Team = .init(name: "Barcelona", image: "barcelona", score: 0)
    @State var awayTeam : Team = .init(name: "Real Madrid", image: "real", score: 0)
    var body: some View {
        VStack() {
            HStack{
                teamView(for: $homeTeam)
                Spacer()
                Text("vs")
                Spacer()
                teamView(for: $awayTeam)
            }
            Button {
                startLiveActivity()
            } label: {
                Text("Start Live Activity")
            }
            Button {
                removeLiveActivity()
            } label: {
                Text("Remove Live Activity")
            }

        }
        .padding()
        .onChange(of: homeTeam, { _, newValue in
            updateLoveActivity()
        })
        .onChange(of: awayTeam, { _, newValue in
            updateLoveActivity()
        })
    }
    private func teamView(for team : Binding<Team>) -> some View {
        VStack{
            Image(team.wrappedValue.image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50,height: 50)
            Text(team.wrappedValue.name)
                .font(.title2)
            Text("\(team.wrappedValue.score)")
                .font(.title3)
                .bold()
            Button {
                team.wrappedValue.score += 1
            } label: {
                Label("Gol", systemImage: "soccerball.inverse")
            }
        }
    }
    private func startLiveActivity() {
        let matchAtributes = MatchAttributes(title: "La-Liga", leagueImage: "laliga")
        let match : Match = .init(homeTeam: homeTeam, awayTeam: awayTeam, league: "Laliga")
        let initialContentState = ActivityContent(state: MatchAttributes.ContentState(match: match), staleDate: nil)
        
        do{
            _ = try Activity<MatchAttributes>.request(attributes: matchAtributes, content: initialContentState)
        }catch{
            print(error.localizedDescription)
        }
    }
    private func removeLiveActivity() {
        if let activity = Activity<MatchAttributes>.activities.last {
            Task{
                await activity.end(activity.content,dismissalPolicy: .immediate)
            }
        }
    }
    private func updateLoveActivity() {
        if let activity = Activity<MatchAttributes>.activities.last {
            let contentState :  MatchAttributes.ContentState = .init(match: .init(homeTeam: homeTeam, awayTeam: awayTeam, league: "laliga"))
            Task{
                await activity.update(ActivityContent<MatchAttributes.ContentState>(state: contentState, staleDate: nil))
            }
        }
    }
    
}
#Preview {
    ContentView()
}

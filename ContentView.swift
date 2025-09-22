//
//  ContentView.swift
//  project1
//
//  Created by Jenny Nguyen on 9/18/25.
//

import SwiftUI

struct ContentView: View {
    @State private var progress: Double = 0.3
    @State private var isPlaying = false
    @State private var like = false
    @State private var shuffleOn = false
    @State private var replayOn = false
    
    let songDuration: Double = 277
    
    var body: some View {
        VStack (alignment: .leading){
            HStack{
                Image(systemName: "chevron.down")
                    .font(.caption2)
                Spacer()
                Text("fall of 2025")
                    .font(.caption)
                Spacer()
                Image(systemName: "ellipsis")
                
            }
            .padding(.top, 10)
            .padding(.bottom, 120)
            
            Image("AlbumCover")
                .resizable()
                .scaledToFill()
            
            HStack {
                Text("loml")
                    .bold()
                    .font(.title2)
                Spacer()
                VStack (alignment: .trailing) {
                    Button(action: {
                        like.toggle()
                    }) {
                        Image(systemName:like ? "heart.fill": "heart")

                    }
                    
                }
            }
            .padding(EdgeInsets(top: 50, leading: 0, bottom: 0, trailing: 0))
            
            Text("Taylor Swift")
                .foregroundStyle(.background)
                .font(.caption)
            
            Slider(value: $progress, in: 0...1)
                .accentColor(.white)
                .frame(maxWidth: .infinity)
            
            HStack {
                Text(formatTime(seconds: progress * songDuration))
                Spacer()
                Text(formatTime(seconds: songDuration))
            }
            .font(.caption)
            .foregroundColor(.white)

            
            HStack {
                Button(action: {
                    shuffleOn.toggle()
                }) {
                    Image(systemName: "shuffle")
                        .foregroundColor(shuffleOn ? .green: .white)
                    
                }
                Spacer()
                Image(systemName: "backward.end")
                    .font(.system(size: 40))
                Spacer()
                Button(action: {
                    isPlaying.toggle()
                }) {
                    Image(systemName: isPlaying ? "pause.fill": "play.fill")
                        .font(.system(size:40))
                        .foregroundColor(.white)
                        .padding()
                        .background(Circle().fill(Color.black.opacity(0.4)))
                }
                Spacer()
                Image(systemName: "forward.end")
                    .font(.system(size: 40))
                Spacer()
                
                Button(action: {
                    replayOn.toggle()
                }) {
                    Image(systemName: "repeat")
                        .foregroundColor(replayOn ? .green: .white)
                }
                .font(.title2)
                
            }
            HStack (alignment: .bottom){
                Image(systemName: "airplay.audio")
                Spacer()
                Image(systemName: "square.and.arrow.up")
                    
            }
            .font(.title3)
            .padding(EdgeInsets(top: 15, leading: 2, bottom: 0, trailing: 0))
        }
        
        .padding(EdgeInsets(top: 20, leading: 20, bottom: 20, trailing: 20))
     //   .frame(height: 900)
        .foregroundStyle(Color(.white))
        .background(Color.gray)
    }
    func formatTime(seconds: Double) -> String {
        let minutes = Int(seconds)/60
        let secs = Int(seconds) % 60
        return String(format: "%d:%02d", minutes, secs)
    }
}

#Preview {
    ContentView()
}

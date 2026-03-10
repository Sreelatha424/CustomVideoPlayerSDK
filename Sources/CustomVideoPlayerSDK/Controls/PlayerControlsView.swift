//
//  PlayerControlsView.swift
//  CustomVideoPlayerSDK
//
//  Created by Madhala Sreelatha on 10/03/26.
//

import SwiftUI

struct PlayerControlsView: View {
    
    @ObservedObject var manager: VideoPlayerManager
    
    var body: some View {
        
        VStack {
            
            Slider(
                value: $manager.progress,
                in: 0...(manager.duration > 0 ? manager.duration : 1),
                onEditingChanged: { editing in
                    if !editing {
                        manager.seek(to: manager.progress)
                    }
                }
            )
            .disabled(manager.duration == 0)
            
            HStack(spacing: 40) {
                
                Button {
                    manager.backward()
                } label: {
                    Image(systemName: "gobackward.10")
                }
                
                Button {
                    manager.isPlaying ? manager.pause() : manager.play()
                } label: {
                    Image(systemName:
                        manager.isPlaying ? "pause.fill":"play.fill"
                    )
                }
                
                Button {
                    manager.forward()
                } label: {
                    Image(systemName: "goforward.10")
                }
                
                Menu {
                    
                    Button("0.5x") { manager.setPlaybackSpeed(0.5) }
                    Button("1x") { manager.setPlaybackSpeed(1) }
                    Button("1.5x") { manager.setPlaybackSpeed(1.5) }
                    Button("2x") { manager.setPlaybackSpeed(2) }
                    
                } label: {
                    Image(systemName: "speedometer")
                }
                
                QualitySelectorView(manager: manager)
            }
            
            .font(.title2)
        }
        .padding()
    }
}

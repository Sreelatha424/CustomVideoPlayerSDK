//
//  CustomVideoPlayer.swift
//  CustomVideoPlayerSDK
//
//  Created by Madhala Sreelatha on 10/03/26.
//

import SwiftUI

public struct CustomVideoPlayer: View {

    @StateObject private var manager = VideoPlayerManager()

    let source: PlayerSource

    public init(source: PlayerSource) {
        self.source = source
    }

    public var body: some View {

        ZStack {

            if case let .video(url) = source {

                PlayerView(player: manager.player)
                    .onAppear {
                        manager.loadVideo(url: url)
                    }

                VStack {
                    Spacer()
                    PlayerControlsView(manager: manager)
                        .background(Color.black.opacity(0.1))
                        .zIndex(1)
                }

            } else if case let .image(url) = source {

                AsyncImage(url: url) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }

            }
        }
    }
}

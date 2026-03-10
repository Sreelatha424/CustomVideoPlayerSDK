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

            switch source {

            case .video(let url):

                PlayerView(player: manager.player)
                    .onAppear {
                        manager.loadVideo(url: url)
                    }

            case .image(let url):

                AsyncImage(url: url) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
            }

            VStack {

                Spacer()

                PlayerControlsView(manager: manager)
                    .background(Color.black.opacity(0.1))
                    .zIndex(1)
            }
        }
    }
}

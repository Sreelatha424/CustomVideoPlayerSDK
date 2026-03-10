//
//  PlayerView.swift
//  CustomVideoPlayerSDK
//
//  Created by Madhala Sreelatha on 10/03/26.
//

import SwiftUI
import AVFoundation

final class PlayerUIView: UIView {

    override static var layerClass: AnyClass {
        AVPlayerLayer.self
    }

    var playerLayer: AVPlayerLayer {
        return layer as! AVPlayerLayer
    }

}

struct PlayerView: UIViewRepresentable {

    let player: AVPlayer

    func makeUIView(context: Context) -> PlayerUIView {

        let view = PlayerUIView()

        view.playerLayer.player = player
        view.playerLayer.videoGravity = .resizeAspect

        return view
    }

    func updateUIView(_ uiView: PlayerUIView, context: Context) {
        uiView.playerLayer.player = player
    }
}

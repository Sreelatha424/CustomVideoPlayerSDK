//
//  VideoPlayerManager.swift
//  CustomVideoPlayerSDK
//
//  Created by Madhala Sreelatha on 10/03/26.
//

import SwiftUI
import AVFoundation

@MainActor
public class VideoPlayerManager: ObservableObject {
    
    public let player = AVPlayer()
    
    @Published public var isPlaying = false
    @Published public var progress: Double = 0
    @Published public var duration: Double = 1
    
    @Published public var qualities: [String] = ["Auto","360p","720p","1080p"]
    
    nonisolated(unsafe) private var timeObserver: Any?
    
    deinit {

        if let observer = timeObserver {
            player.removeTimeObserver(observer)
        }

    }
    
    public init() {}
    
    public func loadVideo(url: URL) {

        let item = AVPlayerItem(url: url)
        player.replaceCurrentItem(with: item)

        player.pause()

        observeTime()
    }
    
    private func observeTime() {

        let interval = CMTime(seconds: 1, preferredTimescale: 600)

        timeObserver = player.addPeriodicTimeObserver(
            forInterval: interval,
            queue: .main
        ) { [weak self] time in
            
            guard let self = self else { return }

            Task { @MainActor in

                self.progress = CMTimeGetSeconds(time)

                if let duration = self.player.currentItem?.duration.seconds,
                   duration.isFinite {
                    self.duration = duration
                }

            }
        }
    }
    
    @MainActor public func play() {
        player.play()
        isPlaying = true
    }
    
    @MainActor public func pause() {
        player.pause()
        isPlaying = false
    }
    
    public func forward() {
        
        let current = CMTimeGetSeconds(player.currentTime())
        
        player.seek(
            to: CMTime(seconds: current + 10, preferredTimescale: 600)
        )
    }
    
    public func backward() {
        
        let current = CMTimeGetSeconds(player.currentTime())
        
        player.seek(
            to: CMTime(seconds: current - 10, preferredTimescale: 600)
        )
    }
    
    public func seek(to value: Double) {
        
        player.seek(
            to: CMTime(seconds: value, preferredTimescale: 600)
        )
    }
    
    @MainActor public func setPlaybackSpeed(_ speed: Float) {
        
        player.rate = speed
        
    }
    
    public func changeQuality(_ quality: String) {
        
        guard let item = player.currentItem else { return }
        
        switch quality {
        
        case "360p":
            item.preferredPeakBitRate = 800000
            
        case "720p":
            item.preferredPeakBitRate = 2500000
            
        case "1080p":
            item.preferredPeakBitRate = 5000000
            
        default:
            item.preferredPeakBitRate = 0
        }
    }
}

//
//  QualitySelectorView.swift
//  CustomVideoPlayerSDK
//
//  Created by Madhala Sreelatha on 10/03/26.
//

import SwiftUI

struct QualitySelectorView: View {
    
    @ObservedObject var manager: VideoPlayerManager
    
    var body: some View {
        
        Menu {
            
            ForEach(manager.qualities, id:\.self) { quality in
                
                Button(quality) {
                    
                    manager.changeQuality(quality)
                    
                }
            }
            
        } label: {
            
            Image(systemName:"gearshape")
        }
    }
}

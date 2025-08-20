//
//  HandTrackingApp.swift
//  HandTracking
//
//  Created by Irene Chen on 8/7/25.
//

import SwiftUI

@main
struct HandTrackingApp: App {
    
    @State private var appModel = AppModel()
    @State private var avPlayerViewModel = AVPlayerViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
//            if avPlayerViewModel.isPlaying {
//                AVPlayerView(viewModel: avPlayerViewModel)
//            } else {
//                ContentView()
//                    .environment(appModel)
//            }
        }
        ImmersiveSpace(id: "StackingSpace") {
            StackingView()
        }
//        ImmersiveSpace(id: appModel.immersiveSpaceID) {
//            ImmersiveView()
//                .environment(appModel)
//                .onAppear {
//                    appModel.immersiveSpaceState = .open
//                    avPlayerViewModel.play()
//                }
//                .onDisappear {
//                    appModel.immersiveSpaceState = .closed
//                    avPlayerViewModel.reset()
//                }
//        }
//        .immersionStyle(selection: .constant(.full), in: .full)
    }
}

//
//  StackingView.swift
//  HandTracking
//
//  Created by Irene Chen on 8/19/25.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct StackingView: View {
    @StateObject var model = HandTrackingViewModel()
    
    var body: some View {
        RealityView{ content in
            // add our content entity
            content.add(model.setupContentEntity())
        } .task {
            // run ARKit Session
            await model.runSession()
        } .task {
            // process our hand updates
            await model.processHandUpdates()
        } .task {
            // process our world reconstruction
        } .gesture(SpatialTapGesture().targetedToAnyEntity().onEnded({ value in Task {
            // place cube here
            }
        }))
    }
}

#Preview {
    StackingView()
}

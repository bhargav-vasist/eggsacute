//
//  ExecutionModeViewBridge.swift
//  Eggs-a-cute
//
//  Created by bhargavvasist on 03/09/25.
//


import SwiftUI

struct ExecutionModeViewBridge: View {
    @ObservedObject var bridge = ExecutionModeBridge.shared
    @ObservedObject var store = TaskStore.shared // You can switch to singleton if you want persistence
    
    var body: some View {
        ExecutionModeView(store: store)
            .onChange(of: bridge.isActive) { oldVal, newVal in
                if !newVal {
                    ExecutionWindowController.shared.finishClosing()
                }
            }
    }
}

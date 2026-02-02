//
//  CreateButton.swift
//  RoomCaptureApp
//
//  Created by Naina  on 20/04/2024.
//

import SwiftUI
import RealityKit

@MainActor
struct CreateButton: View {
    @State private var sessions: [ObjectCaptureSession] = []
    @State private var isMultiSessionActive: Bool = false
    let session: ObjectCaptureSession
    
    var body: some View {
        VStack {
            Button(action: {
                performAction()
            }, label: {
                Text(label)
                    .foregroundStyle(.white)
                    .padding()
                    .background(.tint)
                    .clipShape(Capsule())
            })
            
            // Toggle for multi-session capturing
            Toggle(isOn: $isMultiSessionActive) {
                Text("Enable Multi-Session")
            }
            .padding()
        }
    }
    
    private var label: LocalizedStringKey {
        if session.state == .ready {
            return "Start detecting"
        } else if session.state == .detecting {
            return "Start capturing"
        } else {
            return "Undefined"
        }
    }
    
    private func performAction() {
        if session.state == .ready {
            let isDetecting = session.startDetecting()
            print(isDetecting ? "▶️ Start detecting" : "😨 Not start detecting")
        } else if session.state == .detecting {
            session.startCapturing()
        } else {
            print("Undefined")
        }
    }
    
    private func startNewSession() {
        let newSession = ObjectCaptureSession()
        newSession.startDetecting()
        sessions.append(newSession)
        print("New session started.")
    }
    
    private func combineSessions() {
        // Placeholder function to handle combining data from multiple sessions.
        // This could include custom data processing to merge captured point clouds, images, etc.
        print("Combining data from \(sessions.count) sessions.")
    }
}


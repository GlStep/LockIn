//
//  LockInApp.swift
//  LockIn
//
//  Created by Gleb Stepanov on 24.12.26.
//

import SwiftUI
import AppKit

@main
struct LockInApp: App {
    @State private var tracker = Tracker()
    
    var body: some Scene {
        MenuBarExtra("Lock-In", systemImage: "flame") {
            Text("Active: \(tracker.currentApp)")
            Button("Exit") {NSApp.terminate(nil)}
        }
    }
}

@MainActor @Observable
final class Tracker {
    var currentApp = "-"
    private var since = Date()
    
    init() {
        update()
        NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main) {
            [weak self] _ in MainActor.assumeIsolated { self?.update() }
        }
    }
    
    private func update() {
        let name = NSWorkspace.shared.frontmostApplication?.localizedName ?? "Unknown"
        guard name != currentApp else {return}
        print("\(currentApp): \(Int(Date().timeIntervalSince(since))) s")
        currentApp = name
        since = Date()
    }
}

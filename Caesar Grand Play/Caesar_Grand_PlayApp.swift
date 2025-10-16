//
//  Caesar_Grand_PlayApp.swift
//  Caesar Grand Play

import SwiftUI

@main
struct Caesar_Grand_PlayApp: App {
    @UIApplicationDelegateAdaptor(CaesarAppDelegate.self) private var appDelegate
    var body: some Scene {
        WindowGroup {
            CaesarGameInitialView()
        }
    }
}

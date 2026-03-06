//
//  SaveBiteKutaisiApp.swift
//  SaveBiteKutaisi
//
//  Created by Apple on 13.11.25.
//

import SwiftUI

@main
struct SaveBiteKutaisiApp: App {
    @StateObject private var model = AppModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(model)
                .environment(\.locale, model.locale)
                .preferredColorScheme(nil)
        }
    }
}

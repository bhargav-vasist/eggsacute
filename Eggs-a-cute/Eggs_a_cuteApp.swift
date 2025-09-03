//
//  Eggs_a_cuteApp.swift
//  Eggs-a-cute
//
//  Created by bhargavvasist on 03/09/25.
//

import SwiftUI

@main
struct Eggs_a_cuteApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

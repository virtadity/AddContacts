//
//  AddContactsApp.swift
//  AddContacts
//
//  Created by Данила Зарубин on 18.12.2024.
//

import SwiftUI

@main
struct AddContactsApp: App {
    private let coreDataStack = CoreDataStack(modelName: "ContactsModel")
    @AppStorage("appHasData") var appHasData = false
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, coreDataStack.managedObjectContext)
                .environmentObject(coreDataStack)
        }
    }
}

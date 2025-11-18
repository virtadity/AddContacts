//
//  ContentView.swift
//  AddContacts
//
//  Created by Данила Зарубин on 18.12.2024.
//

import SwiftUI

struct ContentView: View {
    @FetchRequest(
        sortDescriptors: [
            NSSortDescriptor(keyPath: \Contact.lastName, ascending: true),
            NSSortDescriptor(keyPath: \Contact.firstName, ascending: true),
        ]
    )
    var contacts: FetchedResults<Contact>
    
    @State private var isAddContactPresented = false
    
    @EnvironmentObject var coreDataStack: CoreDataStack
    
    var body: some View {
        NavigationStack {
            List(contacts, id: \.self) {
                ContactView(contact: $0)
            }
            .listStyle(.plain)
            .navigationTitle("Contacts")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                Button {
                    isAddContactPresented.toggle()
                } label: {
                    Image(systemName: "plus")
                        .font(.headline)
                }
            }
            .sheet(isPresented: $isAddContactPresented) {
                AddNewContact()
                    .environmentObject(coreDataStack)
            }
        }
    }
}

#Preview {
    ContentView()
}

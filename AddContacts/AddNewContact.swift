//
//  AddNewContact.swift
//  AddContacts
//
//  Created by Данила Зарубин on 18.12.2024.
//

import SwiftUI

struct AddNewContact: View {
    @EnvironmentObject var coreDataStack: CoreDataStack
    @Environment(\.dismiss) private var dismiss
    @State var firstName = ""
    @State var lastName = ""
    @State var phoneNumber = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                TextField("First Name", text: $firstName)
                TextField("Last Name", text: $lastName)
                TextField("Phone Number", text: $phoneNumber)
                    .keyboardType(.phonePad)
                Spacer()
            }
            .padding(16)
            .navigationTitle("Add A New Contact")
            .toolbar {
                Button(action: saveContact) {
                    Image(systemName: "checkmark")
                        .font(.headline)
                }
                .disabled(isDisabled)
            }
        }
    }
    
    private var isDisabled: Bool {
        firstName.isEmpty || lastName.isEmpty || phoneNumber.isEmpty
    }
    
    private func saveContact() {
        coreDataStack.insertContact(firstName: firstName, lastName: lastName, phoneNumber: phoneNumber)
        coreDataStack.save()
        dismiss()
    }
}

#Preview {
    AddNewContact()
}

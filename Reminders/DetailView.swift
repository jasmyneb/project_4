//
//  DetailView.swift
//  Reminders
//
//  Created by Jasmyne Brown on 3/22/26.
//
import SwiftUI

struct ReminderDetailView: View {
    @Binding var reminder: Reminder
    var color: Color
    
    var body: some View {
        Form {
            Section(header: Text("Title")) {
                TextField("Reminder", text: $reminder.title)
            }
            
            Section(header: Text("Description")) {
                TextField("Description", text: $reminder.description)
            }
            
            Section(header: Text("Date")) {
                DatePicker("Select Date", selection: $reminder.date, displayedComponents: [.date])
            }
            
            Section {
                Toggle("Completed", isOn: $reminder.isCompleted)
                    .tint(color)
            }
        }
        .navigationTitle("Edit Reminder")
        .navigationBarTitleDisplayMode(.inline)
    }
}

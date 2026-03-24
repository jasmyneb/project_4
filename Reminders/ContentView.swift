//
//  ContentView.swift
//  Reminders
//
//  Created by Jasmyne Brown on 3/19/26.
//


import SwiftUI

struct ContentView: View {
    @State private var isEditingPage: Bool = false
    
    @State private var page: RemindersPage = RemindersPage(
        title: "My Reminders",
        items: [
            Reminder(title: "Groceries", description: "Milk, bread, eggs", date: Date()),
            Reminder(title: "Homework", description: "COMP 110, CHIN 102", date: Date()),
            Reminder(title: "iOS Project", description: "Reminders", date: Date())
        ],
        color: .blue
    )
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    HStack{
                        Text(page.title)
                            .font(.system(size: 36, weight: .bold, design: .rounded))
                            .foregroundColor(page.color)
                            .padding()
                        
                        Spacer()
                        
                            .navigationTitle("")
                            .navigationBarTitleDisplayMode(.inline)
                            .toolbar {
                                ToolbarItem(placement: .navigationBarTrailing) {
                                    Button {
                                        isEditingPage = true
                                    } label: {
                                        Image(systemName: "info.circle")
                                            .foregroundColor(page.color)
                                    }
                                }
                            }
                        }
                    List {
                        ForEach(page.items.indices, id: \.self) { index in
                            NavigationLink {
                                ReminderDetailView(reminder: $page.items[index], color: page.color)
                            } label: {
                                HStack(alignment: .top, spacing: 12) {
                                    
                                    Button(action: {
                                        page.items[index].isCompleted.toggle()
                                    }) {
                                        Image(systemName: page.items[index].isCompleted ? "checkmark.circle.fill" : "circle")
                                            .foregroundColor(page.color)
                                            .font(.system(size: 24, weight: .bold, design: .rounded))
                                    }
                                    .buttonStyle(.plain)
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack {
                                            Text(page.items[index].title)
                                                .font(.system(size: 20, weight: .medium, design: .rounded))
                                            
                                            Spacer()
                                            
                                            Text(page.items[index].date, style: .date)
                                                .font(.system(size: 14))
                                                .foregroundColor(.gray)
                                        }
                                        
                                        Text(page.items[index].description)
                                            .font(.system(size: 14))
                                            .foregroundColor(.gray)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                            
                        .onDelete { indexSet in
                            page.items.remove(atOffsets: indexSet)
                        }
                    }
                    .listStyle(.plain)
                }
                
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            page.items.append(Reminder(title: "New Reminder", description: "", date: Date()))
                        } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .padding()
                                .background(page.color)
                                .clipShape(Circle())
                                .shadow(radius: 5)
                        }
                        .padding()
                    }
                }
            }
            
            .sheet(isPresented: $isEditingPage) {
                EditSheet(title: $page.title, selectedColor: $page.color)
            }
        }
    }
}

#Preview {
    ContentView()
}

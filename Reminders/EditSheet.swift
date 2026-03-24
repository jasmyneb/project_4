//
//  EditSheet.swift
//  Reminders
//
//  Created by Jasmyne Brown on 3/10/26.
//

import SwiftUI

struct EditSheet: View {
    
    @Binding var title: String
    @Binding var selectedColor: Color
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            
            HStack {
                Image(systemName: "list.bullet.circle.fill")
                
                TextField("Page title", text: $title)
            }
            .font(.title2)
            
            ColorChooser(selectedColor: $selectedColor)
            
            Spacer()
            
            Button("Done") {
                dismiss()
            }
        }
        .foregroundStyle(selectedColor)
        .padding()
    }
}

#Preview {
    @Previewable @State var title: String = "Reminders"
    @Previewable @State var selectedColor: Color = .red
    
    EditSheet(title: $title, selectedColor: $selectedColor)
        .preferredColorScheme(.dark)
}

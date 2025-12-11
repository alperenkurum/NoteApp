//
//  NotesCellView.swift
//  NoteApp
//
//  Created by Ibrahim Alperen Kurum on 5.12.2025.
//

import SwiftUI

struct NotesCellView: View {
    var note: Note
    var onToggleCheck: () -> Void
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(note.title)
                    .font(.headline)
                    .lineLimit(1)
                    .truncationMode(.tail)
                Text(note.text)
                    .font(.caption)
                    .lineLimit(2)
                    .truncationMode(.tail)
            }
            Spacer()
            
            Image(systemName: note.check ? "checkmark.circle.fill" : "circle")
                .resizable()
                .frame(width: 20, height: 20)
                .onTapGesture {
                    onToggleCheck()
                }
        }
    }
}

#Preview {
    NotesCellView(
        note: Note(id: UUID(), title: "Note Title", text: "Note Description Note Description Note Description Note Description Note Description Note Description Note Description Note Description", check: false),
        onToggleCheck: {}
    )

}


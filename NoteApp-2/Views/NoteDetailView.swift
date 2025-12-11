//
//  NoteDetailView.swift
//  NoteApp-2
//
//  Created by Ibrahim Alperen Kurum on 8.12.2025.
//

import SwiftUI

struct NoteDetailView: View {
    var showEditOrSave: Bool
    var updateNote: ((_ title: String, _ body: String) -> Void)?
    var newNote: ((_ title: String, _ body: String) -> Void)?
    @State var titleText: String = ""
    @State var bodyText: String = ""
    @Binding var isEditing: Bool
    var body: some View {
        NavigationStack {
            TextField("Note Başlığı", text: $titleText)
                .padding()
                .background(isEditing ? Color.gray.opacity(0.1) : Color.gray.opacity(0.2))
                .cornerRadius(14)
                .disabled(!isEditing)
                .font(.headline)
                .padding()
            ZStack(alignment: .topLeading) {
                TextEditor(text: $bodyText)
                    .padding(8)
                    .scrollContentBackground(.hidden)
                    .disabled(!isEditing)
                    .background(isEditing ? Color.gray.opacity(0.1) : Color.gray.opacity(0.2))
                    .cornerRadius(8)
                if bodyText.isEmpty {
                    Text("Not girmeye başlayabilirsiniz ...")
                        .foregroundStyle(.placeholder)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 14)
                        .font(.system(size: 16).italic())
                }
            }
            .frame(maxHeight: 800)
            .padding()
            .navigationTitle(showEditOrSave ? "Not Detay" : "Yeni Not")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        if isEditing && !titleText.isEmpty && !bodyText.isEmpty {
                            showEditOrSave ? updateNote?(titleText, bodyText): newNote?(titleText, bodyText)
                        } else if !titleText.isEmpty && !bodyText.isEmpty {
                            withAnimation(.easeInOut) {
                                $isEditing.wrappedValue.toggle()
                            }
                        } else {
                            //popup
                        }
                    }) {
                        Text(isEditing ? "Save": "Edit")
                    }
                }
            }
        }
    }
}

#Preview {
    NoteDetailView(showEditOrSave: false, isEditing: .constant(true))
}

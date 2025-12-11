//
//  ContentView.swift
//  NoteApp-2
//
//  Created by Ibrahim Alperen Kurum on 8.12.2025.
//

import SwiftUI

struct MainNoteView: View {
    @StateObject var noteViewModel = MainViewModel()
    var body: some View {
        NavigationStack {
            List(noteViewModel.filteredNotes) { note in
                NotesCellView(note: note) {
                    noteViewModel.toggleNoteCheck(note)
                }
                .onTapGesture {
                    noteViewModel.selectNoteForEditing(note)
                }
                .swipeActions {
                    Button(role: .destructive) {
                        noteViewModel.deleteNote(note)
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
            .animation(.easeInOut, value: noteViewModel.filteredNotes)
            .navigationTitle("Notlar")
            .searchable(text: $noteViewModel.searchText, placement: .automatic, prompt: "Not aramasi ...")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        noteViewModel.addButtonTapped()
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $noteViewModel.showAddNoteView) {
                NoteDetailView(
                    showEditOrSave: false,
                    newNote: { title, body in
                        noteViewModel.save(note: Note(id: UUID(), title: title, text: body))
                    }
                    ,isEditing: .constant(true)
                )
            }
            .sheet(isPresented: $noteViewModel.showEditView, onDismiss: {
                noteViewModel.isEditing = false
            }) {
                NoteDetailView(
                    showEditOrSave: true,
                    updateNote: { title, body in
                        noteViewModel.update(noteAt: noteViewModel.selectedNoteIndex, title: title, text: body)
                    }
                    ,titleText: noteViewModel.notes[noteViewModel.selectedNoteIndex ?? 0].title
                    ,bodyText: noteViewModel.notes[noteViewModel.selectedNoteIndex ?? 0].text
                    ,isEditing: $noteViewModel.isEditing
                )
            }

        }
        
        .onAppear {
            noteViewModel.fetchNotes()
        }
    }
}

#Preview {
    MainNoteView()
}

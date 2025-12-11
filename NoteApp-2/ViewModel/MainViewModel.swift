//
//  MainViewModel.swift
//  NoteApp-2
//
//  Created by Ibrahim Alperen Kurum on 8.12.2025.
//

import SwiftUICore

final class MainViewModel: ObservableObject {
    @Published var notes: [Note] = []
    @Published var searchText: String = ""
    @Published var showAddNoteView: Bool = false
    @Published var showEditView: Bool = false
    @Published var selectedNoteIndex: Int?
    @Published var isEditing: Bool = false
    
    private let noteStorage: NoteStorage = CoreDataNoteStorage()
    
    func fetchNotes() {
        notes = noteStorage.fetchAllNotes()
    }
    
    var filteredNotes: [Note] {
        guard !searchText.isEmpty else {
            return notes
        }
        return notes.filter {
            $0.title.lowercased().contains(searchText.lowercased())
        }
    }
    
    func deleteNote(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes.remove(at: index)
            noteStorage.deleteNote(noteId: note.id)
        }
    }

    func addButtonTapped() {
        selectedNoteIndex = nil
        showAddNoteView = true
    }
    
    func save(note: Note) {
        noteStorage.saveNote(note: note)
        notes.append(note)
        showAddNoteView = false
    }
    
    func toggleNoteCheck(_ note: Note) {
        guard let index = notes.firstIndex(where: { $0.id == note.id }) else { return }
        notes[index].check.toggle()
        noteStorage.updateNote(with: notes[index])
    }
    
    func selectNoteForEditing(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            selectedNoteIndex = index
            showEditView = true
        }
    }
    
    func update(noteAt index: Int?, title: String, text: String) {
        guard let index = index else { return }
        notes[index].title = title
        notes[index].text = text
        noteStorage.updateNote(with: notes[index])
        showEditView = false
    }
}

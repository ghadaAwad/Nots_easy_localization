import 'dart:math';
import '../models/note_model.dart';
import '../services/shared_prefs_service.dart';
import 'package:flutter/material.dart';

class NoteController {
  List<Note> notes = [];

  Future<void> loadNotes() async {
    notes = await SharedPrefsService.loadNotes();
  }

  Future<void> addNote(String title, String content, DateTime date) async {
    final random = Random();
    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      dateTime: date,
      colorValue:
          Colors.primaries[random.nextInt(Colors.primaries.length)].value,
    );
    notes.add(note);
    await SharedPrefsService.saveNotes(notes);
  }

  Future<void> deleteNote(String id) async {
    notes.removeWhere((n) => n.id == id);
    await SharedPrefsService.saveNotes(notes);
  }

  Future<void> updateNote(Note updatedNote) async {
    final index = notes.indexWhere((n) => n.id == updatedNote.id);
    if (index != -1) {
      notes[index] = updatedNote;
      await SharedPrefsService.saveNotes(notes);
    }
  }
}

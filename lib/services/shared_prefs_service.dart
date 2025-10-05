import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note_model.dart';

class SharedPrefsService {
  static const String notesKey = 'notes';

  static Future<List<Note>> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(notesKey);
    if (data == null) return [];

    final List decoded = jsonDecode(data);
    final List<Note> notes = [];

    for (var item in decoded) {
      try {
        // نتأكد إن البيانات مش فاضية
        if (item is Map<String, dynamic> && item['id'] != null) {
          notes.add(Note.fromJson(item));
        }
      } catch (e) {
        // لو في بيانات تالفة نتجاهلها
        continue;
      }
    }

    return notes;
  }

  static Future<void> saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final data = jsonEncode(notes.map((e) => e.toJson()).toList());
    await prefs.setString(notesKey, data);
  }
}

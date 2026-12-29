import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'note.dart';

const _storageKey = 'notes';

Future<List<Note>> loadNotes() async {
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(_storageKey);
  if (raw == null) return [];
  final list = jsonDecode(raw) as List<dynamic>;
  return list
      .map((item) => Note.fromJson(item as Map<String, dynamic>))
      .toList();
}

Future<void> saveNotes(List<Note> notes) async {
  final prefs = await SharedPreferences.getInstance();
  final encoded = jsonEncode(notes.map((n) => n.toJson()).toList());
  await prefs.setString(_storageKey, encoded);
}
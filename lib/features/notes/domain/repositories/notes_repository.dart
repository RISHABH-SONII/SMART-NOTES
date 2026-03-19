import '../entities/note.dart';

abstract class NotesRepository {
  Future<List<Note>> getNotes({required int offset, required int limit});
  Future<List<Note>> getFavoriteNotes();
  Future<List<Note>> searchNotes(String query);
  Future<Note> getNoteById(String id);
  Future<void> saveNote(Note note);
  Future<void> deleteNote(String id);
}

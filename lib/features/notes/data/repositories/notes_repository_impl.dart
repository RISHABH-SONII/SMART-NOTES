import '../../domain/entities/note.dart';
import '../../domain/repositories/notes_repository.dart';
import '../datasources/notes_local_data_source.dart';
import '../models/note_model.dart';
import '../../../../core/error/failures.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NotesLocalDataSource localDataSource;

  NotesRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Note>> getNotes({required int offset, required int limit}) async {
    try {
      return await localDataSource.getNotes(offset: offset, limit: limit);
    } catch (e) {
      throw const CacheFailure('Failed to pull local notes'); // Simplified for assignment
    }
  }

  @override
  Future<List<Note>> getFavoriteNotes() async {
    try {
      return await localDataSource.getFavoriteNotes();
    } catch (e) {
      throw const CacheFailure('Failed to pull favorites');
    }
  }

  @override
  Future<List<Note>> searchNotes(String query) async {
    try {
      return await localDataSource.searchNotes(query);
    } catch (e) {
      throw const CacheFailure('Search failed');
    }
  }

  @override
  Future<Note> getNoteById(String id) async {
    return await localDataSource.getNoteById(id);
  }

  @override
  Future<void> saveNote(Note note) async {
    try {
      await localDataSource.cacheNote(NoteModel.fromEntity(note));
    } catch (e) {
      throw const CacheFailure('Save note failed');
    }
  }

  @override
  Future<void> deleteNote(String id) async {
    try {
      await localDataSource.deleteNote(id);
    } catch (e) {
      throw const CacheFailure('Delete note failed');
    }
  }
}

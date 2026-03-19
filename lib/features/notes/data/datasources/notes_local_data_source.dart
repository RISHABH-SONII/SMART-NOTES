import '../../../../core/database/database_helper.dart';
import '../../../../core/error/failures.dart';
import '../models/note_model.dart';
import 'package:sqflite/sqflite.dart';

abstract class NotesLocalDataSource {
  Future<List<NoteModel>> getNotes({required int offset, required int limit});
  Future<List<NoteModel>> getFavoriteNotes();
  Future<List<NoteModel>> searchNotes(String query);
  Future<NoteModel> getNoteById(String id);
  Future<void> cacheNote(NoteModel note);
  Future<void> deleteNote(String id);
}

class NotesLocalDataSourceImpl implements NotesLocalDataSource {
  final DatabaseHelper dbHelper;

  NotesLocalDataSourceImpl({required this.dbHelper});

  @override
  Future<List<NoteModel>> getNotes({required int offset, required int limit}) async {
    try {
      final db = await dbHelper.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DatabaseHelper.tableNotes,
        orderBy: 'createdAt DESC',
        limit: limit,
        offset: offset,
      );
      return List.generate(maps.length, (i) => NoteModel.fromJson(maps[i]));
    } catch (e) {
      throw const CacheFailure('Failed to load notes from database');
    }
  }

  @override
  Future<List<NoteModel>> getFavoriteNotes() async {
    try {
      final db = await dbHelper.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DatabaseHelper.tableNotes,
        where: 'isFavorite = ?',
        whereArgs: [1],
        orderBy: 'createdAt DESC',
      );
      return List.generate(maps.length, (i) => NoteModel.fromJson(maps[i]));
    } catch (e) {
      throw const CacheFailure('Failed to load favorite notes');
    }
  }

  @override
  Future<List<NoteModel>> searchNotes(String query) async {
    try {
      final db = await dbHelper.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DatabaseHelper.tableNotes,
        where: 'title LIKE ? OR description LIKE ? OR content LIKE ? OR tags LIKE ?',
        whereArgs: ['%$query%', '%$query%', '%$query%', '%$query%'],
        orderBy: 'createdAt DESC',
      );
      return List.generate(maps.length, (i) => NoteModel.fromJson(maps[i]));
    } catch (e) {
      throw const CacheFailure('Failed to search notes');
    }
  }

  @override
  Future<NoteModel> getNoteById(String id) async {
    try {
      final db = await dbHelper.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DatabaseHelper.tableNotes,
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return NoteModel.fromJson(maps.first);
      } else {
        throw const CacheFailure('Note not found');
      }
    } catch (e) {
      throw const CacheFailure('Error getting note by ID');
    }
  }

  @override
  Future<void> cacheNote(NoteModel note) async {
    try {
      final db = await dbHelper.database;
      await db.insert(
        DatabaseHelper.tableNotes,
        note.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw const CacheFailure('Failed to cache note');
    }
  }

  @override
  Future<void> deleteNote(String id) async {
    try {
      final db = await dbHelper.database;
      await db.delete(
        DatabaseHelper.tableNotes,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw const CacheFailure('Failed to delete note');
    }
  }
}

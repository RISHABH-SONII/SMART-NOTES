import '../entities/note.dart';
import '../repositories/notes_repository.dart';

class GetNotes {
  final NotesRepository repository;
  GetNotes(this.repository);

  Future<List<Note>> call({required int offset, required int limit}) async {
    return await repository.getNotes(offset: offset, limit: limit);
  }
}

class SaveNote {
  final NotesRepository repository;
  SaveNote(this.repository);

  Future<void> call(Note note) async {
    return await repository.saveNote(note);
  }
}

class DeleteNote {
  final NotesRepository repository;
  DeleteNote(this.repository);

  Future<void> call(String id) async {
    return await repository.deleteNote(id);
  }
}

class GetFavoriteNotes {
  final NotesRepository repository;
  GetFavoriteNotes(this.repository);

  Future<List<Note>> call() async {
    return await repository.getFavoriteNotes();
  }
}

class SearchNotes {
  final NotesRepository repository;
  SearchNotes(this.repository);

  Future<List<Note>> call(String query) async {
    return await repository.searchNotes(query);
  }
}

// AI Summarization Simulated Usecase
class GenerateAiSummary {
  Future<String> call(String noteContent) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 2));
    
    if (noteContent.isEmpty) return "The note is empty, couldn't generate summary.";
    
    return "AI Summary: This note primarily discusses key concepts related to ${noteContent.split(' ').take(3).join(' ')}... and explores various implementation details. Ensure to review the associated tags for better organization.";
  }
}

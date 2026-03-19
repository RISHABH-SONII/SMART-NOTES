import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/note_usecases.dart';
import 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  final GetNotes getNotes;
  final SaveNote saveNote;
  final DeleteNote deleteNote;
  final GetFavoriteNotes getFavoriteNotes;
  final SearchNotes searchNotes;
  final GenerateAiSummary generateAiSummary;

  NotesCubit({
    required this.getNotes,
    required this.saveNote,
    required this.deleteNote,
    required this.getFavoriteNotes,
    required this.searchNotes,
    required this.generateAiSummary,
  }) : super(NotesInitial());

  int _currentOffset = 0;
  final int _limit = 10;
  bool _isFetchingMore = false;

  Future<void> loadInitNotes() async {
    emit(NotesLoading());
    try {
      _currentOffset = 0;
      final notes = await getNotes(offset: _currentOffset, limit: _limit);
      emit(NotesLoaded(notes: notes, hasReachedMax: notes.length < _limit));
    } catch (e) {
      emit(const NotesError('Failed to load notes'));
    }
  }

  Future<void> loadMoreNotes() async {
    if (state is NotesLoaded) {
      final currentState = state as NotesLoaded;
      if (currentState.hasReachedMax || _isFetchingMore) return;

      _isFetchingMore = true;
      try {
        _currentOffset += _limit;
        final nextNotes = await getNotes(offset: _currentOffset, limit: _limit);
        
        if (nextNotes.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(currentState.copyWith(
            notes: List.of(currentState.notes)..addAll(nextNotes),
            hasReachedMax: nextNotes.length < _limit,
          ));
        }
      } catch (e) {
        // Silent fail on load more to avoid disrupting UI
      } finally {
        _isFetchingMore = false;
      }
    }
  }

  Future<void> createNote({
    required String title,
    required String description,
    required String content,
    required List<String> tags,
    required int priority,
  }) async {
    final note = Note(
      id: const Uuid().v4(),
      title: title,
      description: description,
      content: content,
      tags: tags,
      priority: priority,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await saveNote(note);
    await loadInitNotes(); // Refresh list after saving
  }

  Future<void> editNote(Note updatedNote) async {
    final note = updatedNote.copyWith(updatedAt: DateTime.now());
    await saveNote(note);
    await loadInitNotes();
  }

  Future<void> removeNote(String id) async {
    await deleteNote(id);
    if (state is NotesLoaded) {
      final currentState = state as NotesLoaded;
      final updatedList = currentState.notes.where((note) => note.id != id).toList();
      emit(currentState.copyWith(notes: updatedList));
    } else {
      await loadInitNotes();
    }
  }

  Future<void> toggleFavorite(Note note) async {
    final updated = note.copyWith(isFavorite: !note.isFavorite, updatedAt: DateTime.now());
    await saveNote(updated);
    
    if (state is NotesLoaded) {
      final currentState = state as NotesLoaded;
      final updatedList = currentState.notes.map((n) => n.id == note.id ? updated : n).toList();
      emit(currentState.copyWith(notes: updatedList));
    }
  }

  Future<void> generateSummaryForNote(Note note) async {
    if (state is NotesLoaded) {
      final currentState = state as NotesLoaded;
      emit(currentState.copyWith(isGeneratingAi: true));
      
      try {
        final summary = await generateAiSummary(note.content.isNotEmpty ? note.content : note.description);
        final updatedNote = note.copyWith(aiSummary: summary, updatedAt: DateTime.now());
        await saveNote(updatedNote);
        
        // Update state
        final updatedList = currentState.notes.map((n) => n.id == note.id ? updatedNote : n).toList();
        emit(currentState.copyWith(notes: updatedList, isGeneratingAi: false));
      } catch (e) {
        emit(currentState.copyWith(isGeneratingAi: false));
      }
    }
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      await loadInitNotes();
      return;
    }
    emit(NotesLoading());
    try {
      final results = await searchNotes(query);
      emit(NotesLoaded(notes: results, hasReachedMax: true));
    } catch (e) {
      emit(const NotesError('Search failed'));
    }
  }
}

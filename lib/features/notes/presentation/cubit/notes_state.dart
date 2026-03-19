import 'package:equatable/equatable.dart';
import '../../domain/entities/note.dart';

abstract class NotesState extends Equatable {
  const NotesState();
  
  @override
  List<Object?> get props => [];
}

class NotesInitial extends NotesState {}

class NotesLoading extends NotesState {}

class NotesLoaded extends NotesState {
  final List<Note> notes;
  final bool hasReachedMax;
  final bool isGeneratingAi;

  const NotesLoaded({
    required this.notes,
    this.hasReachedMax = false,
    this.isGeneratingAi = false,
  });

  NotesLoaded copyWith({
    List<Note>? notes,
    bool? hasReachedMax,
    bool? isGeneratingAi,
  }) {
    return NotesLoaded(
      notes: notes ?? this.notes,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isGeneratingAi: isGeneratingAi ?? this.isGeneratingAi,
    );
  }

  @override
  List<Object?> get props => [notes, hasReachedMax, isGeneratingAi];
}

class NotesError extends NotesState {
  final String message;

  const NotesError(this.message);

  @override
  List<Object?> get props => [message];
}

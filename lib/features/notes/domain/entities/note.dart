import 'package:equatable/equatable.dart';

class Note extends Equatable {
  final String id;
  final String title;
  final String description;
  final String content;
  final List<String> tags;
  final int priority; // 0=High, 1=Medium, 2=Low
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isFavorite;
  final String aiSummary;

  const Note({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.tags,
    required this.priority,
    required this.createdAt,
    required this.updatedAt,
    this.isFavorite = false,
    this.aiSummary = '',
  });

  Note copyWith({
    String? id,
    String? title,
    String? description,
    String? content,
    List<String>? tags,
    int? priority,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isFavorite,
    String? aiSummary,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      content: content ?? this.content,
      tags: tags ?? this.tags,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isFavorite: isFavorite ?? this.isFavorite,
      aiSummary: aiSummary ?? this.aiSummary,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        content,
        tags,
        priority,
        createdAt,
        updatedAt,
        isFavorite,
        aiSummary,
      ];
}

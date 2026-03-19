import 'package:flutter/material.dart';
import '../core/theme/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../features/notes/presentation/cubit/notes_cubit.dart';
import '../features/notes/presentation/cubit/notes_state.dart';
import '../features/notes/domain/entities/note.dart';
import 'create_edit_note_screen.dart';

class NoteDetailScreen extends StatelessWidget {
  final Note note;
  const NoteDetailScreen({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeCubit>();
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<NotesCubit, NotesState>(
          builder: (context, state) {
            // Find the updated note if it exists in state
            Note currentNote = note;
            if (state is NotesLoaded) {
              final found = state.notes.where((n) => n.id == note.id).toList();
              if (found.isNotEmpty) currentNote = found.first;
            }

            return Column(
              children: [
                _buildBackBar(context, currentNote),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildOfflineBadge(),
                        SizedBox(height: 14),
                        Text(
                          currentNote.title,
                          style: TextStyle(fontFamily: 'Syne', fontSize: 22, fontWeight: FontWeight.w800, height: 1.2, color: Theme.of(context).colorScheme.onSurface),
                        ),
                        SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ...currentNote.tags.map((t) => _buildTag(t, AppTheme.teal, AppTheme.tealDim)),
                          ],
                        ),
                        SizedBox(height: 24),
                        Text(
                          currentNote.description,
                          style: TextStyle(color: AppTheme.text2, fontSize: 14, height: 1.7),
                        ),
                        SizedBox(height: 16),
                        Text(
                          currentNote.content,
                          style: TextStyle(color: AppTheme.text2, fontSize: 14, height: 1.7),
                        ),
                        SizedBox(height: 32),
                        _buildAiSection(context, currentNote, state is NotesLoaded && state.isGeneratingAi),
                        SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBackBar(BuildContext context, Note currentNote) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppTheme.border)),
              alignment: Alignment.center,
              child: Icon(Icons.arrow_back_rounded, size: 18),
            ),
          ),
          SizedBox(width: 12),
          Text('Note', style: TextStyle(fontFamily: 'Syne', fontSize: 16, fontWeight: FontWeight.w600)),
          const Spacer(),
          GestureDetector(
            onTap: () {
              context.read<NotesCubit>().toggleFavorite(currentNote);
            },
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: currentNote.isFavorite ? AppTheme.amberDim : AppTheme.surface, borderRadius: BorderRadius.circular(10), border: Border.all(color: currentNote.isFavorite ? AppTheme.amber.withOpacity(0.3) : AppTheme.border)),
              alignment: Alignment.center,
              child: Icon(currentNote.isFavorite ? Icons.star_rounded : Icons.star_border_rounded, size: 16, color: currentNote.isFavorite ? AppTheme.amber : AppTheme.text),
            ),
          ),
          SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CreateEditNoteScreen(note: currentNote)));
            },
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: AppTheme.purpleDim, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppTheme.accent.withOpacity(0.3))),
              alignment: Alignment.center,
              child: Icon(Icons.edit_rounded, size: 16, color: AppTheme.accent),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOfflineBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: AppTheme.amberDim, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.amber.withOpacity(0.3))),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 6, height: 6, decoration: BoxDecoration(color: AppTheme.amber, shape: BoxShape.circle)),
          SizedBox(width: 6),
          Text('OFFLINE CACHED', style: TextStyle(color: AppTheme.amber, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
        ],
      ),
    );
  }

  Widget _buildTag(String text, Color color, Color bgColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.3))),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          SizedBox(width: 6),
          Text(text, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildAiSection(BuildContext context, Note currentNote, bool isGeneratingAi) {
    final hasSummary = currentNote.aiSummary.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(gradient: AppTheme.accentGradient, borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.auto_awesome, color: Theme.of(context).colorScheme.onSurface, size: 16),
            ),
            SizedBox(width: 12),
            Text('AI Insights', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
            const Spacer(),
            if (!hasSummary && !isGeneratingAi)
              GestureDetector(
                onTap: () => context.read<NotesCubit>().generateSummaryForNote(currentNote),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(gradient: AppTheme.accentGradient, borderRadius: BorderRadius.circular(10), boxShadow: [BoxShadow(color: AppTheme.accent.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 4))]),
                  child: Row(
                    children: [
                      Icon(Icons.file_download_outlined, color: Colors.white, size: 14),
                      SizedBox(width: 6),
                      Text('Generate Summary', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            if (isGeneratingAi)
              SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: AppTheme.accent, strokeWidth: 2)),
          ],
        ),
        SizedBox(height: 16),
        if (hasSummary)
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.accent.withOpacity(0.3))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.check_circle_outline, color: AppTheme.accent, size: 14),
                    SizedBox(width: 6),
                    Text('AI-GENERATED SUMMARY', style: TextStyle(color: AppTheme.accent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  currentNote.aiSummary,
                  style: TextStyle(color: AppTheme.text2, fontSize: 13, height: 1.6),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

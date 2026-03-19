import 'package:flutter/material.dart';
import '../core/theme/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../features/notes/presentation/cubit/notes_cubit.dart';
import '../features/notes/presentation/cubit/notes_state.dart';
import '../features/notes/domain/entities/note.dart';
import 'note_detail_screen.dart';
import 'create_edit_note_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<NotesCubit>().loadMoreNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeCubit>();
    return Scaffold(
      appBar: _buildAppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateEditNoteScreen()));
        },
        backgroundColor: AppTheme.accent,
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: BlocBuilder<NotesCubit, NotesState>(
        builder: (context, state) {
          if (state is NotesLoading && state is! NotesLoaded) {
            return Center(child: CircularProgressIndicator(color: AppTheme.accent));
          } else if (state is NotesError) {
            return Center(child: Text(state.message, style: TextStyle(color: AppTheme.coral)));
          } else if (state is NotesLoaded) {
            final notes = state.notes;
            final pendingNotes = notes.where((n) => n.aiSummary.isEmpty).length;
            
            return RefreshIndicator(
              onRefresh: () => context.read<NotesCubit>().loadInitNotes(),
              color: AppTheme.accent,
              backgroundColor: AppTheme.surface,
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsets.only(bottom: 100),
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildGreeting(pendingCount: pendingNotes),
                    SizedBox(height: 16),
                    if (notes.isNotEmpty) _buildFeaturedCard(notes.first),
                    SizedBox(height: 16),
                    _buildAiSynthesisCard(context),
                    SizedBox(height: 16),
                    // Skip the first note since it's featured
                    ...notes.skip(1).map((note) => Padding(
                      padding: EdgeInsets.only(bottom: 16),
                      child: _buildNoteCard(note),
                    )),
                    if (!state.hasReachedMax && notes.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: CircularProgressIndicator(color: AppTheme.accent),
                        ),
                      ),
                    if (notes.isEmpty)
                      Center(
                        child: Padding(
                          padding: EdgeInsets.all(40),
                          child: Text('No notes yet. Create one!', style: TextStyle(color: AppTheme.text3)),
                        ),
                      ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text('Smart Notes'),
      actions: [
        IconButton(
          icon: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.border2),
            ),
            child: Icon(Icons.search, size: 20, color: AppTheme.text2),
          ),
          onPressed: () {},
        ),
        Container(
          width: 36,
          height: 36,
          margin: EdgeInsets.only(right: 20, left: 8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [AppTheme.accent, AppTheme.teal]),
          ),
          alignment: Alignment.center,
          child: Text('A', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
        ),
      ],
    );
  }

  Widget _buildGreeting({required int pendingCount}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Good morning,', style: TextStyle(color: AppTheme.text3, fontSize: 14)),
          SizedBox(height: 4),
          Row(
            children: [
              Text('Alex ', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'Syne', color: Theme.of(context).colorScheme.onSurface)),
              Text('✦', style: TextStyle(fontSize: 24, color: AppTheme.accent)),
            ],
          ),
          SizedBox(height: 4),
          Text('$pendingCount notes waiting for synthesis', style: TextStyle(color: AppTheme.text3, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard(Note note) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NoteDetailScreen(note: note))),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.purpleDim, width: 1.5),
          gradient: LinearGradient(
            colors: [AppTheme.accent.withOpacity(0.08), AppTheme.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Container(
            decoration: BoxDecoration(border: Border(left: BorderSide(color: AppTheme.accent, width: 3))),
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildBadge('● Active Insight', AppTheme.accent, AppTheme.purpleDim),
                    Text(_formatDate(note.createdAt), style: TextStyle(color: AppTheme.text3, fontSize: 12)),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  note.title,
                  style: TextStyle(fontFamily: 'Syne', fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface),
                  maxLines: 2, overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),
                Text(
                  note.previewText,
                  style: TextStyle(color: AppTheme.text2, fontSize: 13, height: 1.4),
                  maxLines: 2, overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: note.tags.take(2).map((t) => Padding(padding: EdgeInsets.only(right: 8), child: _buildTag(t))).toList(),
                    ),
                    Row(
                      children: [
                        Text('Open', style: TextStyle(color: AppTheme.accent, fontSize: 12, fontWeight: FontWeight.bold)),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, color: AppTheme.accent, size: 14),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAiSynthesisCard(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.purpleDim, width: 1.5),
        gradient: LinearGradient(
          colors: [AppTheme.accent.withOpacity(0.12), AppTheme.teal.withOpacity(0.06)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Weekly Synthesis', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
                  Text('AI GENERATED · RECENT', style: TextStyle(fontSize: 10, color: AppTheme.text3, letterSpacing: 1.0)),
                ],
              )
            ],
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.only(left: 12),
            decoration: BoxDecoration(border: Border(left: BorderSide(color: AppTheme.accent, width: 2))),
            child: Text(
              '"Your notes show a strong focus on tech architecture and minimalist design. You\'ve consistently explored implementation details efficiently."',
              style: TextStyle(color: AppTheme.text2, fontStyle: FontStyle.italic, fontSize: 13, height: 1.5),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildNoteCard(Note note) {
    Color bColor = note.priority == 0 ? AppTheme.coral : (note.priority == 1 ? AppTheme.amber : AppTheme.teal);
    Color bBg = note.priority == 0 ? AppTheme.coralDim : (note.priority == 1 ? AppTheme.amberDim : AppTheme.tealDim);
    String bText = note.priority == 0 ? 'High Priority' : (note.priority == 1 ? 'Thought Fragment' : 'Meeting Note');

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NoteDetailScreen(note: note))),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildBadge(bText, bColor, bBg),
                Text(_formatDate(note.createdAt), style: TextStyle(color: AppTheme.text3, fontSize: 12)),
              ],
            ),
            SizedBox(height: 12),
            Text(note.title, style: TextStyle(fontFamily: 'Syne', fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
            SizedBox(height: 8),
            Text(note.previewText, style: TextStyle(color: AppTheme.text2, fontSize: 13, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
            SizedBox(height: 16),
            if (note.tags.isNotEmpty)
              Wrap(spacing: 8, children: note.tags.take(3).map((t) => _buildTag(t)).toList()),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color color, Color bgColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.3))),
      child: Text(text.toUpperCase(), style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: AppTheme.surface2, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
      child: Text(text, style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.w500)),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    if (difference.inDays == 0) return 'Today';
    if (difference.inDays == 1) return 'Yesterday';
    if (difference.inDays < 7) return '${difference.inDays} days ago';
    return '${date.day}/${date.month}/${date.year}';
  }
}

extension on Note {
  String get previewText => content.isNotEmpty ? content : description;
}

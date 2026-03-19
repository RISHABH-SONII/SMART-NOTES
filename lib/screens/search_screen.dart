import 'package:flutter/material.dart';
import '../core/theme/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../features/notes/presentation/cubit/notes_cubit.dart';
import '../features/notes/presentation/cubit/notes_state.dart';
import '../features/notes/domain/entities/note.dart';
import 'note_detail_screen.dart';
import 'dart:async';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<NotesCubit>().search(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeCubit>();
    // Wrap with WillPopScope to refresh home list when exiting search via back btn
    return Scaffold(
      appBar: AppBar(title: Text('Search')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 14),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.accent),
                boxShadow: [BoxShadow(color: AppTheme.accent.withOpacity(0.1), spreadRadius: 3)],
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: AppTheme.accent, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: _onSearchChanged,
                      style: TextStyle(color: AppTheme.text, fontSize: 13),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Search notes, tags, content...',
                        hintStyle: TextStyle(color: AppTheme.text3),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      _searchController.clear();
                      context.read<NotesCubit>().loadInitNotes();
                    },
                    child: Container(
                      width: 24, height: 24,
                      decoration: BoxDecoration(color: AppTheme.surface2, borderRadius: BorderRadius.circular(6)),
                      alignment: Alignment.center,
                      child: Icon(Icons.close, color: AppTheme.text3, size: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildFilterPill('All', isActive: true),
                SizedBox(width: 6),
                _buildFilterPill('Notes'),
                SizedBox(width: 6),
                _buildFilterPill('Tags'),
                SizedBox(width: 6),
                _buildFilterPill('Dates'),
              ],
            ),
          ),
          SizedBox(height: 14),
          Expanded(
            child: BlocBuilder<NotesCubit, NotesState>(
              builder: (context, state) {
                if (state is NotesLoading) {
                  return Center(child: CircularProgressIndicator(color: AppTheme.accent));
                } else if (state is NotesLoaded) {
                  final query = _searchController.text.toLowerCase();
                  if (query.isEmpty) {
                    return _buildRecentSearches();
                  }

                  if (state.notes.isEmpty) {
                    return Center(child: Text('No results found.', style: TextStyle(color: AppTheme.text3)));
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text('${state.notes.length} RESULTS FOUND', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                      ),
                      SizedBox(height: 10),
                      Expanded(
                        child: ListView.builder(
                          itemCount: state.notes.length,
                          itemBuilder: (context, index) {
                            final note = state.notes[index];
                            return GestureDetector(
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NoteDetailScreen(note: note))),
                              child: _buildResultItem(
                                icon: Icons.newspaper_rounded,
                                title: note.title,
                                subtitle: '${note.tags.join(' · ')} · ${_formatDate(note.createdAt)}',
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSearches() {
    return Container(
      margin: EdgeInsets.only(top: 8),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: AppTheme.border))),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('RECENT SEARCHES (MOCK)', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
          SizedBox(height: 10),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              _buildRecentSearch('quantum'),
              _buildRecentSearch('design'),
              _buildRecentSearch('product roadmap'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPill(String text, {bool isActive = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: isActive ? AppTheme.purpleDim : AppTheme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: isActive ? AppTheme.accent.withOpacity(0.3) : AppTheme.border)),
      child: Text(text, style: TextStyle(color: isActive ? AppTheme.accent : AppTheme.text3, fontSize: 11, fontWeight: FontWeight.w500)),
    );
  }

  Widget _buildResultItem({
    required IconData icon,
    Color? iconColor,
    Color? iconBg,
    required String title,
    required String subtitle,
  }) {
    iconColor ??= AppTheme.text3;
    iconBg ??= AppTheme.surface;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.border))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppTheme.border)),
            alignment: Alignment.center,
            child: Icon(icon, color: iconColor, size: 14),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
                SizedBox(height: 4),
                Text(subtitle, style: TextStyle(fontSize: 10, color: AppTheme.text3)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSearch(String text) {
    return GestureDetector(
      onTap: () {
        _searchController.text = text;
        _onSearchChanged(text);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
        child: Text(text, style: TextStyle(color: AppTheme.text3, fontSize: 11)),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

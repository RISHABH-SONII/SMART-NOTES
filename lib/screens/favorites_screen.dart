import 'package:flutter/material.dart';
import '../core/theme/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../features/notes/presentation/cubit/notes_cubit.dart';
import '../features/notes/presentation/cubit/notes_state.dart';
import '../features/notes/domain/entities/note.dart';
import 'note_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeCubit>();
    return Scaffold(
      appBar: _buildAppBar(),
      body: BlocBuilder<NotesCubit, NotesState>(
        builder: (context, state) {
          if (state is NotesLoaded) {
            final favorites = state.notes.where((n) => n.isFavorite).toList();
            if (favorites.isEmpty) {
              return _buildEmptyState(context);
            }
            return _buildPopulatedState(favorites, context);
          } else if (state is NotesLoading) {
            return Center(child: CircularProgressIndicator(color: AppTheme.accent));
          } else {
            return _buildEmptyState(context);
          }
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text('Favorites'),
      actions: [
        IconButton(
          icon: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppTheme.border2)),
            child: Icon(Icons.sort_rounded, size: 20, color: AppTheme.text2),
          ),
          onPressed: () {},
        ),
        SizedBox(width: 12),
      ],
    );
  }

  Widget _buildPopulatedState(List<Note> favorites, BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Starred Notes', style: TextStyle(fontFamily: 'Syne', fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  border: Border.fromBorderSide(BorderSide(color: AppTheme.border)),
                ),
                child: Text('${favorites.length} notes', style: TextStyle(color: AppTheme.text3, fontSize: 11)),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ...favorites.map((note) => Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: _buildFavCard(note, context),
                )),
                SizedBox(height: 80), // Nav bar pad
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(color: AppTheme.amberDim, borderRadius: BorderRadius.circular(24), border: Border.all(color: AppTheme.amber.withOpacity(0.3))),
              alignment: Alignment.center,
              child: Icon(Icons.star_rounded, color: AppTheme.amber, size: 40),
            ),
            SizedBox(height: 16),
            Text('No favorites yet', style: TextStyle(fontFamily: 'Syne', fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
            SizedBox(height: 12),
            Text('Star your most important notes to access them quickly from here', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.text3, fontSize: 13, height: 1.5)),
            SizedBox(height: 32),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              decoration: BoxDecoration(gradient: AppTheme.accentGradient, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: AppTheme.accent.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 6))]),
              child: Text('Browse Notes', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavCard(Note note, BuildContext context) {
    Color bColor = note.priority == 0 ? AppTheme.coral : (note.priority == 1 ? AppTheme.amber : AppTheme.teal);
    Color bBg = note.priority == 0 ? AppTheme.coralDim : (note.priority == 1 ? AppTheme.amberDim : AppTheme.tealDim);
    String bText = note.priority == 0 ? 'High Priority' : (note.priority == 1 ? 'Thought' : 'Meeting');

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NoteDetailScreen(note: note))),
      child: Container(
        decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.border)),
        padding: EdgeInsets.all(16),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: bBg, borderRadius: BorderRadius.circular(20), border: Border.all(color: bColor.withOpacity(0.3))),
                  child: Text(bText.toUpperCase(), style: TextStyle(color: bColor, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                ),
                SizedBox(height: 8),
                Text(note.title, style: TextStyle(fontFamily: 'Syne', fontSize: 15, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
                SizedBox(height: 8),
                Text(note.content.isNotEmpty ? note.content : note.description, style: TextStyle(color: AppTheme.text2, fontSize: 12, height: 1.5), maxLines: 2, overflow: TextOverflow.ellipsis),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: note.tags.take(2).map((t) => Padding(
                        padding: EdgeInsets.only(right: 6),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: AppTheme.surface2, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.border)),
                          child: Text(t, style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.w500)),
                        ),
                      )).toList(),
                    ),
                    Text('${note.createdAt.day}/${note.createdAt.month}/${note.createdAt.year}', style: TextStyle(color: AppTheme.text3, fontSize: 11)),
                  ],
                )
              ],
            ),
            const Positioned(top: 0, right: 0, child: Icon(Icons.star_rounded, color: AppTheme.amber, size: 20))
          ],
        ),
      ),
    );
  }
}

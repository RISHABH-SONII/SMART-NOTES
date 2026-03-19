import 'package:flutter/material.dart';
import '../core/theme/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../features/notes/presentation/cubit/notes_cubit.dart';
import '../features/notes/domain/entities/note.dart';

class CreateEditNoteScreen extends StatefulWidget {
  final Note? note;
  const CreateEditNoteScreen({super.key, this.note});

  @override
  State<CreateEditNoteScreen> createState() => _CreateEditNoteScreenState();
}

class _CreateEditNoteScreenState extends State<CreateEditNoteScreen> {
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _contentController;
  late int _priorityIndex;
  late List<String> _tags;

  bool get isEditing => widget.note != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _descController = TextEditingController(text: widget.note?.description ?? '');
    _contentController = TextEditingController(text: widget.note?.content ?? '');
    _priorityIndex = widget.note?.priority ?? 0;
    _tags = widget.note?.tags != null ? List.from(widget.note!.tags) : [];
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _addTag(String tag) {
    if (tag.isNotEmpty && !_tags.contains(tag)) {
      setState(() => _tags.add(tag));
    }
  }

  void _removeTag(String tag) {
    setState(() => _tags.remove(tag));
  }

  void _save() {
    if (_titleController.text.isEmpty) return;

    if (isEditing) {
      final updated = widget.note!.copyWith(
        title: _titleController.text,
        description: _descController.text,
        content: _contentController.text,
        priority: _priorityIndex,
        tags: _tags,
      );
      context.read<NotesCubit>().editNote(updated);
    } else {
      context.read<NotesCubit>().createNote(
        title: _titleController.text,
        description: _descController.text,
        content: _contentController.text,
        priority: _priorityIndex,
        tags: _tags,
      );
    }
    Navigator.pop(context); // Go back home
  }

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeCubit>();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildBackBar(context),
            if (isEditing) _buildEditModeIndicator(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('TITLE', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                    SizedBox(height: 6),
                    TextField(
                      controller: _titleController,
                      style: TextStyle(color: AppTheme.text, fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Note Title',
                        hintStyle: TextStyle(color: AppTheme.text3),
                        filled: true,
                        fillColor: AppTheme.surface,
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: isEditing ? AppTheme.border2 : AppTheme.accent)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.accent)),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text('DESCRIPTION', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                    SizedBox(height: 6),
                    TextField(
                      controller: _descController,
                      maxLines: 3,
                      style: TextStyle(color: AppTheme.text2, fontSize: 13, height: 1.6),
                      decoration: InputDecoration(
                        hintText: 'Short description or intro...',
                        hintStyle: TextStyle(color: AppTheme.text3),
                        filled: true,
                        fillColor: AppTheme.surface,
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: isEditing ? AppTheme.teal.withOpacity(0.4) : AppTheme.border2)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.teal)),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text('CONTENT / BODY', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                    SizedBox(height: 6),
                    TextField(
                      controller: _contentController,
                      maxLines: 10,
                      style: TextStyle(color: AppTheme.text2, fontSize: 13, height: 1.6),
                      decoration: InputDecoration(
                        hintText: 'Start writing your note here...',
                        hintStyle: TextStyle(color: AppTheme.text3),
                        filled: true,
                        fillColor: AppTheme.surface,
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.border2)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.accent)),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text('TAGS', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                    SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ..._tags.map((t) => _buildTagChip(t, selected: true, onRemove: () => _removeTag(t))),
                        _buildAddTagChip(),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text('PRIORITY', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: _buildPriorityBtn(0, 'High', AppTheme.coral, AppTheme.coralDim)),
                        SizedBox(width: 8),
                        Expanded(child: _buildPriorityBtn(1, 'Medium', AppTheme.amber, AppTheme.amberDim)),
                        SizedBox(width: 8),
                        Expanded(child: _buildPriorityBtn(2, 'Low', AppTheme.teal, AppTheme.tealDim)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: _save,
              child: _buildSaveBtn(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackBar(BuildContext context) {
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
          Text(isEditing ? 'Edit Note' : 'New Note', style: TextStyle(fontFamily: 'Syne', fontSize: 16, fontWeight: FontWeight.w600)),
          const Spacer(),
          if (isEditing)
            GestureDetector(
              onTap: () {
                context.read<NotesCubit>().removeNote(widget.note!.id);
                Navigator.pop(context); // close edit
                Navigator.pop(context); // close note details
              },
              child: Container(
                width: 36, height: 36,
                decoration: BoxDecoration(color: AppTheme.coralDim, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppTheme.coral.withOpacity(0.2))),
                alignment: Alignment.center,
                child: Icon(Icons.delete_outline_rounded, size: 18, color: AppTheme.coral),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEditModeIndicator() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: AppTheme.amberDim, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppTheme.amber.withOpacity(0.3))),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.edit_note_rounded, color: AppTheme.amber, size: 16),
          SizedBox(width: 8),
          Text('Editing Note', style: TextStyle(color: AppTheme.amber, fontSize: 11, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildTagChip(String text, {bool selected = false, VoidCallback? onRemove}) {
    return GestureDetector(
      onTap: onRemove,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppTheme.purpleDim : AppTheme.surface2,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppTheme.accent.withOpacity(0.3) : AppTheme.border2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, style: TextStyle(color: selected ? AppTheme.accent : AppTheme.text2, fontSize: 12, fontWeight: FontWeight.w500)),
            if (selected) ...[
              SizedBox(width: 6),
              Icon(Icons.close, size: 12, color: AppTheme.accent),
            ]
          ],
        ),
      ),
    );
  }

  Future<void> _showAddTagDialog() async {
    final TextEditingController tagController = TextEditingController();
    final String? result = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text('Add Tag', style: TextStyle(fontFamily: 'Syne', color: Theme.of(context).colorScheme.onSurface, fontSize: 18)),
          content: TextField(
            controller: tagController,
            autofocus: true,
            style: TextStyle(color: AppTheme.text),
            decoration: InputDecoration(
              hintText: 'e.g. Work, Ideas',
              hintStyle: TextStyle(color: AppTheme.text3),
              filled: true,
              fillColor: AppTheme.surface2,
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppTheme.border)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppTheme.accent)),
            ),
            onSubmitted: (val) => Navigator.pop(context, val.trim()),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: AppTheme.text3)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, tagController.text.trim()),
              child: Text('Add', style: TextStyle(color: AppTheme.accent, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );

    if (result != null && result.isNotEmpty) {
      _addTag(result);
    }
  }

  Widget _buildAddTagChip() {
    return GestureDetector(
      onTap: _showAddTagDialog,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border2, style: BorderStyle.solid)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add, size: 14, color: AppTheme.text3),
            SizedBox(width: 4),
            Text('Add', style: TextStyle(color: AppTheme.text3, fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildPriorityBtn(int index, String label, Color color, Color bgColor) {
    bool isSelected = _priorityIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _priorityIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? bgColor : AppTheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isSelected ? color.withOpacity(0.4) : AppTheme.border2),
        ),
        alignment: Alignment.center,
        child: Text(label, style: TextStyle(color: isSelected ? color : AppTheme.text3, fontSize: 12, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildSaveBtn(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(20),
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: isEditing
            ? LinearGradient(colors: [Color(0xFF1D9E75), Color(0xFF0F6E56)])
            : AppTheme.accentGradient,
        boxShadow: [
          BoxShadow(
            color: (isEditing ? const Color(0xFF1D9E75) : AppTheme.accent).withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 18),
          SizedBox(width: 8),
          Text(isEditing ? 'Save Changes' : 'Save Note', style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.bold, color: Colors.white, fontSize: 15)),
        ],
      ),
    );
  }
}

import 'dart:io';

void main() {
  final files = [
    'lib/screens/main_skeleton.dart',
    'lib/screens/home_screen.dart',
    'lib/screens/search_screen.dart',
    'lib/screens/favorites_screen.dart',
    'lib/screens/create_edit_note_screen.dart',
    'lib/screens/note_detail_screen.dart',
  ];

  for (var path in files) {
    var file = File(path);
    if (!file.existsSync()) continue;
    
    var content = file.readAsStringSync();
    
    // add import if missing
    if (!content.contains("import '../core/theme/theme_cubit.dart';")) {
      content = content.replaceFirst("import 'package:flutter/material.dart';", "import 'package:flutter/material.dart';\nimport '../core/theme/theme_cubit.dart';");
    }
    
    // add BlocProvider import if missing (for main_skeleton)
    if (!content.contains("import 'package:flutter_bloc/flutter_bloc.dart';")) {
      content = content.replaceFirst("import 'package:flutter/material.dart';", "import 'package:flutter/material.dart';\nimport 'package:flutter_bloc/flutter_bloc.dart';");
    }
    
    // add watcher
    if (!content.contains('context.watch<ThemeCubit>();')) {
      content = content.replaceFirst('Widget build(BuildContext context) {', 'Widget build(BuildContext context) {\n    context.watch<ThemeCubit>();');
    }
    
    file.writeAsStringSync(content);
  }
  print('Done adding watchers.');
}

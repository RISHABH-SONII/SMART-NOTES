import 'dart:io';

void main() {
  void replaceInFile(String path, Map<String, String> replacements) {
    try {
      var file = File(path);
      if (!file.existsSync()) return;
      var content = file.readAsStringSync();
      var original = content;
      for (var k in replacements.keys) {
        content = content.replaceAll(k, replacements[k]!);
      }
      if (content != original) {
        file.writeAsStringSync(content);
        print('Fixed \$path');
      }
    } catch (e) {
      print('Error \$path: \$e');
    }
  }

  replaceInFile('lib/screens/settings_screen.dart', {
    "Text('Alex Johnson', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white))": "Text('Alex Johnson', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))",
    "Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.white))": "Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.onSurface))",
  });

  replaceInFile('lib/screens/search_screen.dart', {
    "Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white))": "Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))",
  });

  replaceInFile('lib/screens/note_detail_screen.dart', {
    "style: TextStyle(fontFamily: 'Syne', fontSize: 22, fontWeight: FontWeight.w800, height: 1.2, color: Colors.white)": "style: TextStyle(fontFamily: 'Syne', fontSize: 22, fontWeight: FontWeight.w800, height: 1.2, color: Theme.of(context).colorScheme.onSurface)",
    "Icon(Icons.auto_awesome, color: Colors.white, size: 16)": "Icon(Icons.auto_awesome, color: Theme.of(context).colorScheme.onSurface, size: 16)",
    "Text('AI Insights', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white))": "Text('AI Insights', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))",
  });

  replaceInFile('lib/screens/home_screen.dart', {
    "Text('Alex ', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'Syne', color: Colors.white))": "Text('Alex ', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'Syne', color: Theme.of(context).colorScheme.onSurface))",
    "style: TextStyle(fontFamily: 'Syne', fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)": "style: TextStyle(fontFamily: 'Syne', fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)",
    "Icon(Icons.auto_awesome, color: Colors.white, size: 16)": "Icon(Icons.auto_awesome, color: Theme.of(context).colorScheme.onSurface, size: 16)",
    "Text('Weekly Synthesis', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white))": "Text('Weekly Synthesis', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))",
    "Text(note.title, style: TextStyle(fontFamily: 'Syne', fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white))": "Text(note.title, style: TextStyle(fontFamily: 'Syne', fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))",
  });

  replaceInFile('lib/screens/favorites_screen.dart', {
    "Text('Starred Notes', style: TextStyle(fontFamily: 'Syne', fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white))": "Text('Starred Notes', style: TextStyle(fontFamily: 'Syne', fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))",
    "Text('No favorites yet', style: TextStyle(fontFamily: 'Syne', fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white))": "Text('No favorites yet', style: TextStyle(fontFamily: 'Syne', fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))",
    "Text(note.title, style: TextStyle(fontFamily: 'Syne', fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white))": "Text(note.title, style: TextStyle(fontFamily: 'Syne', fontSize: 15, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))",
  });
}

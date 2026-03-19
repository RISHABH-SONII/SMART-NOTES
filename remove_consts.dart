import 'dart:io';

void main() {
  final dirs = [Directory('lib/screens'), Directory('lib/widgets'), Directory('lib/features')];
  
  for (var dir in dirs) {
    if (!dir.existsSync()) continue;
    for (var file in dir.listSync(recursive: true).whereType<File>()) {
      if (file.path.endsWith('.dart')) {
        var content = file.readAsStringSync();
        var newContent = content
            .replaceAll('const TextStyle', 'TextStyle')
            .replaceAll('const Text(', 'Text(')
            .replaceAll('const Icon(', 'Icon(')
            .replaceAll('const Divider(', 'Divider(')
            .replaceAll('const BoxDecoration(', 'BoxDecoration(')
            .replaceAll('const Row(', 'Row(')
            .replaceAll('const Column(', 'Column(')
            .replaceAll('const SizedBox(', 'SizedBox(')
            .replaceAll('const Padding(', 'Padding(')
            .replaceAll('const Center(', 'Center(')
            .replaceAll('const EdgeInsets', 'EdgeInsets')
            .replaceAll('const BorderSide(', 'BorderSide(')
            .replaceAll('const Border(', 'Border(')
            .replaceAll('const LinearGradient(', 'LinearGradient(')
            .replaceAll('const CircularProgressIndicator(', 'CircularProgressIndicator(');
            
        if (content != newContent) {
          file.writeAsStringSync(newContent);
        }
      }
    }
  }
  print('Done removing consts.');
}

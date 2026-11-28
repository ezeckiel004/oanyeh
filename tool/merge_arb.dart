import 'dart:convert';
import 'dart:io';

/// Merges ARB fragments from `lib/l10n/fragments/` and `lib/features/*/l10n/`
/// into `lib/l10n/app_fr.arb`, validating JSON syntax and rejecting duplicate keys.
void main() {
  final sources = <File>[];

  final fragmentsDir = Directory('lib/l10n/fragments');
  if (fragmentsDir.existsSync()) {
    final fragmentFiles = fragmentsDir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('_fr.arb'))
        .toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    sources.addAll(fragmentFiles);
  }

  final featuresDir = Directory('lib/features');
  if (featuresDir.existsSync()) {
    final featureDirs = featuresDir.listSync().whereType<Directory>().toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    for (final featureDir in featureDirs) {
      final l10nDir = Directory('${featureDir.path}${Platform.pathSeparator}l10n');
      if (l10nDir.existsSync()) {
        final featureArbs = l10nDir
            .listSync()
            .whereType<File>()
            .where((f) => f.path.endsWith('_fr.arb'))
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
        sources.addAll(featureArbs);
      }
    }
  }

  if (sources.isEmpty) {
    stderr.writeln('No *_fr.arb files found to merge.');
    exit(1);
  }

  final merged = <String, dynamic>{'@@locale': 'fr'};
  final keyOrigins = <String, String>{};

  for (final file in sources) {
    final raw = file.readAsStringSync().trim();
    if (raw.isEmpty) {
      stderr.writeln('ARB file is empty: ${file.path}');
      exit(1);
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException catch (e) {
      stderr.writeln('Invalid JSON in ${file.path}: ${e.message}');
      exit(1);
    }

    if (decoded is! Map<String, dynamic>) {
      stderr.writeln('ARB root must be a JSON object in ${file.path}');
      exit(1);
    }

    for (final entry in decoded.entries) {
      if (entry.key == '@@locale' || entry.key == '@@last_modified') {
        continue;
      }
      if (merged.containsKey(entry.key)) {
        stderr.writeln(
          'Duplicate ARB key "${entry.key}" in ${file.path} '
          '(already defined in ${keyOrigins[entry.key]}).',
        );
        exit(1);
      }
      merged[entry.key] = entry.value;
      keyOrigins[entry.key] = file.path;
    }
  }

  final outputFile = File('lib/l10n/app_fr.arb');
  outputFile.parent.createSync(recursive: true);
  const encoder = JsonEncoder.withIndent('  ');
  outputFile.writeAsStringSync('${encoder.convert(merged)}\n');
  stdout.writeln(
    'Merged ${sources.length} ARB file(s) (${keyOrigins.length} keys) -> ${outputFile.path}',
  );
}

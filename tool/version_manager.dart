#!/usr/bin/env dart
// Version Manager for Flutter Package
// Usage: dart tool/version_manager.dart <new_version> [--dry-run]
// Example: dart tool/version_manager.dart 1.0.0

// ignore_for_file: avoid_print

import 'dart:io';

void main(List<String> args) {
  if (args.isEmpty || args.contains('--help') || args.contains('-h')) {
    _printUsage();
    exit(0);
  }

  final newVersion = args[0];
  final isDryRun = args.contains('--dry-run');

  if (!_isValidVersion(newVersion)) {
    print(
        '❌ Error: Invalid version format. Use semantic versioning (e.g., 1.0.0)');
    exit(1);
  }

  print('🔄 Version Manager');
  print('━' * 50);
  print('New version: $newVersion');
  print('Mode: ${isDryRun ? "DRY RUN (no files will be modified)" : "LIVE"}');
  print('━' * 50);
  print('');

  final currentVersion = _getCurrentVersion();
  print('Current version: $currentVersion');
  print('Target version: $newVersion');
  print('');

  if (!isDryRun) {
    stdout.write('Proceed with version update? (y/n): ');
    final confirm = stdin.readLineSync()?.toLowerCase();
    if (confirm != 'y' && confirm != 'yes') {
      print('❌ Version update cancelled');
      exit(0);
    }
    print('');
  }

  // Update files
  final updates = <String, bool>{};

  updates['pubspec.yaml'] = _updatePubspec(newVersion, isDryRun);
  updates['CHANGELOG.md'] =
      _updateChangelog(newVersion, currentVersion, isDryRun);
  updates['README.md'] = _updateReadme(newVersion, isDryRun);
  updates['README_Hans.md'] = _updateReadmeHans(newVersion, isDryRun);

  // Print summary
  print('');
  print('━' * 50);
  print('📊 Summary');
  print('━' * 50);

  var successCount = 0;
  var failCount = 0;

  updates.forEach((file, success) {
    final icon = success ? '✅' : '❌';
    print('$icon $file');
    if (success) {
      successCount++;
    } else {
      failCount++;
    }
  });

  print('');
  print('Total: $successCount succeeded, $failCount failed');

  if (isDryRun) {
    print('');
    print('💡 This was a dry run. Run without --dry-run to apply changes.');
  } else if (successCount > 0 && failCount == 0) {
    print('');
    print('✨ Version updated successfully to $newVersion');
    print('');
    print('Next steps:');
    print('  1. Review the changes: git diff');
    print(
        '  2. Commit changes: git add . && git commit -m "chore: bump version to $newVersion"');
    print('  3. Create tag: git tag v$newVersion');
    print('  4. Push changes: git push && git push --tags');
    print('  5. Publish: flutter pub publish');
  }

  exit(failCount > 0 ? 1 : 0);
}

void _printUsage() {
  print('''
Version Manager for Flutter Package

Usage:
  dart tool/version_manager.dart <new_version> [options]

Arguments:
  <new_version>    The new version number (e.g., 1.0.0, 2.1.3)

Options:
  --dry-run        Preview changes without modifying files
  --help, -h       Show this help message

Examples:
  dart tool/version_manager.dart 1.0.0
  dart tool/version_manager.dart 1.2.3 --dry-run

The script will update:
  • pubspec.yaml
  • CHANGELOG.md (adds new version header)
  • README.md
  • README_Hans.md
''');
}

bool _isValidVersion(String version) {
  final pattern =
      RegExp(r'^\d+\.\d+\.\d+(-[a-zA-Z0-9.-]+)?(\+[a-zA-Z0-9.-]+)?$');
  return pattern.hasMatch(version);
}

String _getCurrentVersion() {
  final pubspec = File('pubspec.yaml');
  if (!pubspec.existsSync()) {
    print('❌ Error: pubspec.yaml not found');
    exit(1);
  }

  final content = pubspec.readAsStringSync();
  final match =
      RegExp(r'^version:\s*(.+)$', multiLine: true).firstMatch(content);

  if (match == null) {
    return 'unknown';
  }

  return match.group(1)!.trim();
}

bool _updatePubspec(String newVersion, bool isDryRun) {
  final file = File('pubspec.yaml');
  if (!file.existsSync()) {
    print('⚠️  Warning: pubspec.yaml not found');
    return false;
  }

  try {
    final content = file.readAsStringSync();
    final updated = content.replaceFirst(
      RegExp(r'^version:\s*.+$', multiLine: true),
      'version: $newVersion',
    );

    if (!isDryRun) {
      file.writeAsStringSync(updated);
    }

    print('📝 Updated pubspec.yaml');
    return true;
  } catch (e) {
    print('❌ Error updating pubspec.yaml: $e');
    return false;
  }
}

bool _updateChangelog(String newVersion, String oldVersion, bool isDryRun) {
  final file = File('CHANGELOG.md');
  if (!file.existsSync()) {
    print('⚠️  Warning: CHANGELOG.md not found');
    return false;
  }

  try {
    final content = file.readAsStringSync();
    final today = DateTime.now().toIso8601String().split('T')[0];

    // Find the position after the header section
    final lines = content.split('\n');
    var insertIndex = -1;

    for (var i = 0; i < lines.length; i++) {
      if (lines[i].startsWith('## ')) {
        insertIndex = i;
        break;
      }
    }

    if (insertIndex == -1) {
      print('⚠️  Warning: Could not find insertion point in CHANGELOG.md');
      return false;
    }

    // Create new version entry
    final newEntry = '''
## [$newVersion] - $today

### Added
- 

### Changed
- 

### Fixed
- 

''';

    lines.insert(insertIndex, newEntry);
    final updated = lines.join('\n');

    if (!isDryRun) {
      file.writeAsStringSync(updated);
    }

    print('📝 Updated CHANGELOG.md (added new version entry)');
    return true;
  } catch (e) {
    print('❌ Error updating CHANGELOG.md: $e');
    return false;
  }
}

bool _updateReadme(String newVersion, bool isDryRun) {
  final file = File('README.md');
  if (!file.existsSync()) {
    print('⚠️  Warning: README.md not found');
    return false;
  }

  try {
    final content = file.readAsStringSync();

    // Update installation example
    final updated = content.replaceAllMapped(
      RegExp(r'(dupe_modal_bottom_sheet:\s*)\^?\d+\.\d+\.\d+'),
      (match) => '${match.group(1)}^$newVersion',
    );

    if (!isDryRun) {
      file.writeAsStringSync(updated);
    }

    print('📝 Updated README.md');
    return true;
  } catch (e) {
    print('❌ Error updating README.md: $e');
    return false;
  }
}

bool _updateReadmeHans(String newVersion, bool isDryRun) {
  final file = File('README_Hans.md');
  if (!file.existsSync()) {
    print('ℹ️  Skipping README_Hans.md (not found)');
    return true; // Not a failure if file doesn't exist
  }

  try {
    final content = file.readAsStringSync();

    // Update installation example
    final updated = content.replaceAllMapped(
      RegExp(r'(dupe_modal_bottom_sheet:\s*)\^?\d+\.\d+\.\d+'),
      (match) => '${match.group(1)}^$newVersion',
    );

    if (!isDryRun) {
      file.writeAsStringSync(updated);
    }

    print('📝 Updated README_Hans.md');
    return true;
  } catch (e) {
    print('❌ Error updating README_Hans.md: $e');
    return false;
  }
}

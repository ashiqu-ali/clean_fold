import 'dart:io';

import 'package:path/path.dart' as p;

import '../utils/logger.dart';
import '../utils/string_casing.dart';
import 'templates/bloc_template.dart';
import 'templates/domain_template.dart';
import 'templates/infrastructure_template.dart';

/// Orchestrates the creation of all folders and files for a feature.
class FeatureGenerator {
  /// Generates the full clean architecture folder structure and files
  /// for the given [featureName] (snake_case).
  ///
  /// [basePath] is the resolved base directory (e.g. `lib/src/features/`).
  static Future<void> generate({
    required String featureName,
    required String basePath,
  }) async {
    final featurePascal = featureName.toPascalCase();
    final featureDir = p.join(basePath, featureName);

    final progress = logger.progress('Creating $featureName feature');

    try {
      // --- Directories ---
      final directories = [
        p.join(featureDir, 'application', '${featureName}_bloc'),
        p.join(featureDir, 'domain'),
        p.join(featureDir, 'infrastructure'),
        p.join(featureDir, 'presentation', 'screens'),
        p.join(featureDir, 'presentation', 'widgets'),
      ];

      for (final dir in directories) {
        await Directory(dir).create(recursive: true);
      }

      // --- Files ---
      final files = <String, String>{
        // BLoC files
        p.join(
          featureDir,
          'application',
          '${featureName}_bloc',
          '${featureName}_bloc.dart',
        ): blocTemplate(featureName, featurePascal),
        p.join(
          featureDir,
          'application',
          '${featureName}_bloc',
          '${featureName}_event.dart',
        ): eventTemplate(featureName, featurePascal),
        p.join(
          featureDir,
          'application',
          '${featureName}_bloc',
          '${featureName}_state.dart',
        ): stateTemplate(featureName, featurePascal),
        // Domain
        p.join(
          featureDir,
          'domain',
          'i_${featureName}_repository.dart',
        ): domainTemplate(featurePascal),
        // Infrastructure
        p.join(
          featureDir,
          'infrastructure',
          '${featureName}_repository.dart',
        ): infrastructureTemplate(featureName, featurePascal),
      };

      for (final entry in files.entries) {
        await File(entry.key).writeAsString(entry.value);
      }

      // Add .gitkeep to empty presentation folders
      await File(
        p.join(featureDir, 'presentation', 'screens', '.gitkeep'),
      ).writeAsString('');
      await File(
        p.join(featureDir, 'presentation', 'widgets', '.gitkeep'),
      ).writeAsString('');

      progress.complete('Feature $featureName created successfully!');

      // --- Print tree summary ---
      _printTree(featureName, featurePascal);
    } catch (e) {
      progress.fail('Failed to create feature: $e');
      rethrow;
    }
  }

  /// Prints a clean folder-tree summary to the terminal.
  static void _printTree(String featureSnake, String featurePascal) {
    logger.info('');
    logger.info('  lib/src/features/$featureSnake/');
    logger.info('  ├── application/');
    logger.info('  │   └── ${featureSnake}_bloc/');
    logger.info('  │       ├── ${featureSnake}_bloc.dart');
    logger.info('  │       ├── ${featureSnake}_event.dart');
    logger.info('  │       └── ${featureSnake}_state.dart');
    logger.info('  ├── domain/');
    logger.info('  │   └── i_${featureSnake}_repository.dart');
    logger.info('  ├── infrastructure/');
    logger.info('  │   └── ${featureSnake}_repository.dart');
    logger.info('  └── presentation/');
    logger.info('      ├── screens/');
    logger.info('      └── widgets/');
    logger.info('');
  }
}

import 'dart:io';

import 'package:args/args.dart';
import 'package:path/path.dart' as p;

import 'package:clean_fold/src/generators/feature_generator.dart';
import 'package:clean_fold/src/utils/logger.dart';

const String version = '0.1.0';

/// Regex to validate that the feature name is strict snake_case.
final RegExp _snakeCaseRegex = RegExp(r'^[a-z][a-z0-9_]*$');

void main(List<String> arguments) async {
  final parser = ArgParser()
    ..addCommand('create')
    ..addFlag('help', abbr: 'h', negatable: false, help: 'Show usage info.')
    ..addFlag(
      'version',
      negatable: false,
      help: 'Print the tool version.',
    );

  final ArgResults results;
  try {
    results = parser.parse(arguments);
  } on FormatException catch (e) {
    logger.err(e.message);
    _printUsage(parser);
    exit(1);
  }

  // --- Handle flags ---
  if (results.flag('help')) {
    _printUsage(parser);
    return;
  }

  if (results.flag('version')) {
    logger.info('clean_fold v$version');
    return;
  }

  // --- Require a command ---
  if (results.command == null) {
    logger.err('No command provided.');
    _printUsage(parser);
    exit(1);
  }

  // --- Handle "create" command ---
  if (results.command!.name == 'create') {
    final rest = results.command!.rest;
    if (rest.isEmpty) {
      logger.err('Missing feature name.');
      logger.info('Usage: clean_fold create <feature_name>');
      logger.info('Example: clean_fold create auth');
      exit(1);
    }

    final featureName = rest.first;

    // Validate snake_case
    if (!_snakeCaseRegex.hasMatch(featureName)) {
      logger.err(
        'Invalid feature name "$featureName". '
        'Must be snake_case (e.g. auth, user_profile).',
      );
      exit(1);
    }

    // Resolve base path
    final basePath = _resolveBasePath();

    final featureDir = p.join(basePath, featureName);

    // Check if feature folder already exists
    if (Directory(featureDir).existsSync()) {
      final overwrite = logger.confirm(
        'Feature "$featureName" already exists. Overwrite?',
      );
      if (!overwrite) {
        logger.info('Cancelled. No files were modified.');
        return;
      }
      // Delete existing feature folder before regenerating
      await Directory(featureDir).delete(recursive: true);
    }

    await FeatureGenerator.generate(
      featureName: featureName,
      basePath: basePath,
    );

    logger.success('Done! Feature "$featureName" is ready.');
    return;
  }

  // Unknown command
  logger.err('Unknown command "${results.command!.name}".');
  _printUsage(parser);
  exit(1);
}

/// Resolves the base features path.
///
/// If `lib/` exists in cwd → `lib/src/features/`
/// Otherwise → `features/` in cwd.
String _resolveBasePath() {
  final cwd = Directory.current.path;
  final libDir = Directory(p.join(cwd, 'lib'));

  if (libDir.existsSync()) {
    return p.join(cwd, 'lib', 'src', 'features');
  }

  logger.warn(
    'No lib/ directory found. Falling back to features/ in current directory.',
  );
  return p.join(cwd, 'features');
}

/// Prints CLI usage information.
void _printUsage(ArgParser parser) {
  logger.info('');
  logger.info('Usage: clean_fold <command> [arguments]');
  logger.info('');
  logger.info('Commands:');
  logger.info('  create <feature_name>   Scaffold a clean architecture feature');
  logger.info('');
  logger.info('Flags:');
  logger.info(parser.usage);
}

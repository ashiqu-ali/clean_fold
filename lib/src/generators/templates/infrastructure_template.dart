/// Generates the content for the infrastructure repository file.
///
/// [featureSnake] is the snake_case feature name (e.g. `auth`).
/// [featurePascal] is the PascalCase feature name (e.g. `Auth`).
String infrastructureTemplate(String featureSnake, String featurePascal) {
  return """// import 'package:injectable/injectable.dart';

import '../domain/i_${featureSnake}_repository.dart';

// @LazySingleton(as: I${featurePascal}Repository)
class ${featurePascal}Repository implements I${featurePascal}Repository {}
""";
}

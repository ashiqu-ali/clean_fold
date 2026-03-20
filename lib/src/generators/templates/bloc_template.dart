/// Generates the content for the BLoC file.
///
/// [featureSnake] is the snake_case feature name (e.g. `auth`).
/// [featurePascal] is the PascalCase feature name (e.g. `Auth`).
String blocTemplate(String featureSnake, String featurePascal) {
  return """import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part '${featureSnake}_event.dart';
part '${featureSnake}_state.dart';

class ${featurePascal}Bloc extends Bloc<${featurePascal}Event, ${featurePascal}State> {
  ${featurePascal}Bloc() : super(const ${featurePascal}State());
}
""";
}

/// Generates the content for the BLoC event file.
String eventTemplate(String featureSnake, String featurePascal) {
  return """part of '${featureSnake}_bloc.dart';

sealed class ${featurePascal}Event extends Equatable {
  const ${featurePascal}Event();

  @override
  List<Object> get props => [];
}
""";
}

/// Generates the content for the BLoC state file.
String stateTemplate(String featureSnake, String featurePascal) {
  return """part of '${featureSnake}_bloc.dart';

class ${featurePascal}State extends Equatable {
  const ${featurePascal}State();

  @override
  List<Object?> get props => [];

  ${featurePascal}State copyWith() {
    return const ${featurePascal}State();
  }
}
""";
}

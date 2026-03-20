/// Generates the content for the domain repository interface file.
///
/// [featurePascal] is the PascalCase feature name (e.g. `Auth`).
String domainTemplate(String featurePascal) {
  return """abstract class I${featurePascal}Repository {}
""";
}

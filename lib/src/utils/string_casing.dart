/// Extension on [String] to provide case conversion utilities.
extension StringCasing on String {
  /// Converts a `snake_case` string to `PascalCase`.
  ///
  /// Example:
  /// ```dart
  /// 'user_profile'.toPascalCase() // 'UserProfile'
  /// 'auth'.toPascalCase()         // 'Auth'
  /// 'home_screen'.toPascalCase()  // 'HomeScreen'
  /// ```
  String toPascalCase() {
    return split('_')
        .map(
          (word) => word.isEmpty ? '' : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join();
  }

  /// Converts a `snake_case` string to `camelCase`.
  ///
  /// Example:
  /// ```dart
  /// 'user_profile'.toCamelCase() // 'userProfile'
  /// 'auth'.toCamelCase()         // 'auth'
  /// ```
  String toCamelCase() {
    final pascal = toPascalCase();
    if (pascal.isEmpty) return pascal;
    return '${pascal[0].toLowerCase()}${pascal.substring(1)}';
  }
}

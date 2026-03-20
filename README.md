# clean_fold

<p align="center">
  <a href="https://pub.dev/packages/clean_fold">
    <img src="https://img.shields.io/pub/v/clean_fold?color=blueviolet"/>
  </a>
  <a href="https://pub.dev/packages/clean_fold/score">
    <img src="https://img.shields.io/pub/points/clean_fold?logo=dart"/>
  </a>
  <a href="https://pub.dev/packages/clean_fold/score">
    <img src="https://img.shields.io/pub/likes/clean_fold?logo=dart"/>
  </a>
  <img src="https://img.shields.io/badge/Platform-Dart-blue?logo=dart"/>
  <a href="https://github.com/ashiqu-ali/clean_fold">
    <img src="https://img.shields.io/github/stars/ashiqu-ali/clean_fold?style=social"/>
  </a>
  <a href="https://github.com/ashiqu-ali/clean_fold/blob/main/LICENSE">
    <img src="https://img.shields.io/github/license/ashiqu-ali/clean_fold"/>
  </a>
</p>

A Dart CLI tool to scaffold Flutter clean architecture features instantly with a single command.

## Installation

```bash
dart pub global activate clean_fold
```

## Usage

```bash
clean_fold create <feature_name>
```

### Examples

```bash
clean_fold create auth
clean_fold create user_profile
clean_fold create home_screen
```

Feature names must be **snake_case** (e.g. `auth`, `user_profile`).

## Generated Structure

Running `clean_fold create auth` generates:

```
lib/src/features/auth/
├── application/
│   └── auth_bloc/
│       ├── auth_bloc.dart
│       ├── auth_event.dart
│       └── auth_state.dart
├── domain/
│   └── i_auth_repository.dart
├── infrastructure/
│   └── auth_repository.dart
└── presentation/
    ├── screens/
    └── widgets/
```

## Generated File Contents

### auth_bloc.dart

```dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState());
}
```

### auth_event.dart

```dart
part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}
```

### auth_state.dart

```dart
part of 'auth_bloc.dart';

class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];

  AuthState copyWith() {
    return const AuthState();
  }
}
```

### i_auth_repository.dart

```dart
abstract class IAuthRepository {}
```

### auth_repository.dart

```dart
// import 'package:injectable/injectable.dart';

import '../domain/i_auth_repository.dart';

// @LazySingleton(as: IAuthRepository)
class AuthRepository implements IAuthRepository {}
```

## Injectable Support

The `@LazySingleton` annotation and its import are commented out by default.
When you add `injectable` to your project, simply uncomment them:

```dart
import 'package:injectable/injectable.dart';

import '../domain/i_auth_repository.dart';

@LazySingleton(as: IAuthRepository)
class AuthRepository implements IAuthRepository {}
```

## Path Resolution

- If `lib/` exists in the current directory → generates under `lib/src/features/`
- Otherwise → falls back to `features/` in the current directory

## Overwrite Protection

If the feature folder already exists, you'll be prompted to confirm before overwriting.


---

## ☕ Support

<p align="center">
  <a href="https://www.buymeacoffee.com/ashiqu.ali">
    <img src="https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20coffee&emoji=%E2%98%95&slug=ashiqu.ali&button_colour=FFDD00&font_colour=000000&font_family=Lato&outline_colour=000000&coffee_colour=ffffff"/>
  </a>
</p>

---

## 🌐 Connect

<p align="center">
  <a href="https://www.linkedin.com/in/ashiqu-ali">
    <img src="https://cdn-icons-png.flaticon.com/512/174/174857.png" width="30"/>
  </a>
  &nbsp;&nbsp;
  <a href="https://ashiqu-ali.medium.com/">
    <img src="https://cdn-icons-png.flaticon.com/512/5968/5968906.png" width="30"/>
  </a>
  &nbsp;&nbsp;
  <a href="https://www.instagram.com/ashiqu_ali_">
    <img src="https://cdn-icons-png.flaticon.com/512/174/174855.png" width="30"/>
  </a>
  &nbsp;&nbsp;
  <a href="https://x.com/ashiquali007">
    <img src="https://cdn-icons-png.flaticon.com/512/733/733579.png" width="30"/>
  </a>
</p>
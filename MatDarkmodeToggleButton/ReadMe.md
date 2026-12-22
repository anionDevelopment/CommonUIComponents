# mat_darkmode_toggle_button

## Purpose

`mat_darkmode_toggle_button` is a flutter-widget which lets the user choose the color-scheme of an application between the three modes `system`, `light` and `dark`.
The choice is kept over restarts of the application.

## Idea

Apps and applications usually have a light- and a dark-appearance, and the operating-systems have that setting as well.
Most users want the application to simply follow their operating-system, but they also want to be able to override that for one application.

A two-state switch cannot express that: it only knows "light" and "dark" and therefore loses exactly the mode which most users want.
This widget therefore offers all three modes at the same time, each of them reachable with one tap.

This package is the flutter-equivalent of [ngx-darkmode-toggle-button](https://www.npmjs.com/package/@aniondev/ngx-darkmode-toggle-button), which does the same for angular-applications.

## Example

![The widget in the mode light](Other/Reference/Technical/Images/ToggleButtonLight.png)
![The widget in the mode dark](Other/Reference/Technical/Images/ToggleButtonDark.png)

The three modes are visible at the same time and the active one is highlighted.
In the mode `dark` the same page is dark and the third button is the highlighted one.

## Requirements

- Flutter 3.47 or newer
- [material_ui](https://pub.dev/packages/material_ui) in exactly version 1.13.0, because the package pins this version: the widget is built on the material-library of this package and not on `package:flutter/material.dart` of the Flutter-SDK. The two are separate copies of the material-library whose types (`MaterialApp`, `Theme`, `ThemeMode`, ...) do not mix, so the application has to use `package:material_ui/material_ui.dart` as well
- A `MaterialApp` which declares both a `theme` and a `darkTheme` (the widget uses material-3-components and chooses between those two themes, it does not bring a theme of its own)

## Installation

The package is published at [pub.dev/packages/mat_darkmode_toggle_button](https://pub.dev/packages/mat_darkmode_toggle_button).

```text
flutter pub add mat_darkmode_toggle_button
```

## Usage

### 1. Declare the two themes once

The package does not build a theme and does not exchange one at runtime.
It only decides which of the two themes the application already declared is used, by setting the `themeMode` of the `MaterialApp`:

```dart
MaterialApp(
  theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
  darkTheme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark)),
  themeMode: mode,
  home: const HomePage(),
)
```

The application's own widgets must take their colors from the theme (`Theme.of(context).colorScheme.onSurface` and so on).
A hard-coded color stays as it is when the mode changes.

### 2. Load the stored mode before the first frame

Without this the application is visible in the mode `system` for a moment after every start before it switches to the mode the user actually chose:

```dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final MatDarkmodeController controller = MatDarkmodeController();
  await controller.loadPersistedMode();
  runApp(MyApplication(controller: controller));
}
```

### 3. Put the scope around the application

`MatDarkmodeScope` rebuilds the application when the mode changes and makes the controller reachable for every widget below it, so the controller does not have to be passed through the widget-tree:

```dart
class MyApplication extends StatelessWidget {
  const MyApplication({super.key, required this.controller});

  final MatDarkmodeController controller;

  @override
  Widget build(BuildContext context) {
    return MatDarkmodeScope(
      controller: controller,
      builder: (BuildContext context, ThemeMode mode) => MaterialApp(
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
        darkTheme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark)),
        themeMode: mode,
        home: const HomePage(),
      ),
    );
  }
}
```

### 4. Use the widget

Anywhere below the scope, for example in an app-bar or on a settings-page:

```dart
AppBar(
  title: const Text('My application'),
  actions: const <Widget>[MatDarkmodeToggleButton()],
)
```

By default the buttons only show their icon, which is what fits into an app-bar.
On a settings-page there is usually space for the labels:

```dart
const MatDarkmodeToggleButton(showLabels: true)
```

Every label which is not set shows its translated default-text (see [Translations](#translations)).
The labels can be replaced by other texts:

```dart
MatDarkmodeToggleButton(
  semanticsLabel: 'Farbschema',
  lightLabel: 'Hell',
  systemLabel: 'System',
  darkLabel: 'Dunkel',
)
```

If the widget is used without a `MatDarkmodeScope` then the controller is passed to it directly:

```dart
MatDarkmodeToggleButton(controller: controller)
```

### 5. Read or set the mode from code

The controller is a `ValueListenable<ThemeMode?>`, so the mode can be read and written from anywhere - for example to store it in the profile of the user:

```dart
controller.addListener(() {
  final ThemeMode? mode = controller.value;
  // for example: send the mode to the backend of your application
});

await controller.setMode(ThemeMode.dark);
```

The mode can also be set to `null` (`await controller.setMode(null);`), which states that no mode is chosen.
This is meant for an application which manages the choice itself (for example in the profile of the user) and wants to show that the user did not choose anything: the application then follows the operating-system like in the mode `ThemeMode.system` (the `builder` of the `MatDarkmodeScope` gets `ThemeMode.system`), but the control marks none of its buttons.

Below a `MatDarkmodeScope` the controller is reached with `MatDarkmodeScope.of(context)`.

## Behavior

| Mode                       | `MaterialApp.themeMode` | Result                                                                 |
| -------------------------- | ----------------------- | ---------------------------------------------------------------------- |
| `ThemeMode.system`         | `ThemeMode.system`      | follows the operating-system-theme                                     |
| `ThemeMode.light`          | `ThemeMode.light`       | always `MaterialApp.theme`, the operating-system is ignored            |
| `ThemeMode.dark`           | `ThemeMode.dark`        | always `MaterialApp.darkTheme`, the operating-system is ignored        |
| `null` (no mode is chosen) | `ThemeMode.system`      | follows the operating-system-theme, no button of the control is marked |

The mode is stored under the key `theme`, by default with `shared_preferences`.
A missing or an invalid value is treated as `ThemeMode.system`, which is also the default for a user who did not choose anything yet.
While no mode is chosen (`null`) nothing is stored (a `ThemeModeStore` gets `null` passed to `save`); that state is only reached by setting it from code and therefore has to be set again by the application after a restart.

Where the mode is stored is a decision of the application, so the store is exchangeable: an application which keeps the settings of its users in its own database or in its backend implements `ThemeModeStore` and passes it to the controller, so that the choice of a user is not bound to one device:

```dart
MatDarkmodeController(store: MyOwnThemeModeStore())
```

The package brings two implementations: `SharedPreferencesThemeModeStore` (the default) and `InMemoryThemeModeStore`, which forgets the choice when the application ends and which is what the testcases use.

## Structure

The flutter-package is located in `mat_darkmode_toggle_button` and consists of three parts, all of them exported by `lib/mat_darkmode_toggle_button.dart`:

- `MatDarkmodeController` holds the chosen mode and stores it in a `ThemeModeStore`.
- `MatDarkmodeScope` provides the controller to the widgets below it and applies the mode.
- `MatDarkmodeToggleButton` is the control itself.

The testcases are located beside them in `mat_darkmode_toggle_button/test`, and `mat_darkmode_toggle_button/example` contains the demo-application.

## Translations

The default-texts of the widget ("Color scheme", "Light", "System" and "Dark") are translated into every culture of the list which ScriptCollection's `GeneralUtilities.get_common_supported_ui_languages_for_flutter(True)` defines.
They are generated by `flutter gen-l10n` into the class `MatDarkmodeToggleButtonLocalizations`, so an application which shows the widget registers its delegate:

```dart
MaterialApp(
  localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
    MatDarkmodeToggleButtonLocalizations.delegate,
    // The texts of the material-widgets the widget is built on. They have to come from material_ui (and not from the
    // generated "localizationsDelegates", which refer to the material-library of the Flutter-SDK).
    ...GlobalMaterialLocalizations.delegates,
    // ... the other delegates of the application
  ],
  // ...
)
```

A text which the application passes to the widget itself is shown as it is and is not translated.

`lib/l10n/app_en.arb` defines which texts exist and their English texts.
All other arb-files are maintained by `Other/CommonTasks.py` out of the xlf-files in `Other/Resources/Translations` and are not edited by hand.

## Build and test

The codeunit is built and tested by the scripts of the CommonProjectStructure, so by the pipeline of the repository (`task bb` in the repository-root).

Besides the unit-tests, there are visual-regression-tests in `mat_darkmode_toggle_button/test/visual_regression`, which compare a screenshot of a demo-page with a baseline-image in `Other/Resources/VisualRegressionBaselines`.
They run inside a container so that the result does not depend on the operating-system of the developer, and a plain `flutter test` therefore skips them (see `mat_darkmode_toggle_button/dart_test.yaml`).
After an intended change of the appearance the baseline-images are regenerated with `task uvrb`; the two example-images of this readme are generated by the same run.

The demo-application is started with `task rdmatdarkmode`.

## Further information

- The reference of this codeunit is documented in [index.md](./Other/Reference/ReferenceContent/index.md).
- Which requirements have to be fulfilled to run the scripts of this codeunit is documented in [Hints.md](./Other/Reference/ReferenceContent/Hints.md).
- How this codeunit is built is documented in [HowToBuild.md](./Other/Reference/ReferenceContent/HowToBuild.md).

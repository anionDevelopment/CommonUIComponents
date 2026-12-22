# mat_culture_selector

## Purpose

`mat_culture_selector` is a flutter-widget which lets the user choose a culture (for example `en-GB`, `de`, `de-AT` or `fr`) from a configurable list of cultures.

## Idea

Applications which are available in several languages or regional variants usually need one control which lets the user switch between them.
Which cultures are offered - and which text is shown for each of them - differs per application, so the widget does not hard-code either: it takes the list as a parameter and only reports which culture the user chose.
Applying the chosen culture (for example switching the locale of the application) is deliberately left to the application which uses the widget.
For an application which simply wants to offer every culture, the package ships such a list as `allCultures`, which the application passes explicitly: every language of the country-information of the repository on its own (for example `de`, `German`) and every common combination of a language and a country (for example `de-AT`, `German (Austria)`).
`allCultures` is generated from `Other/Resources/CountryInformation` (`Languages.csv`, `CommonForeignLanguagesInCountries.csv` and `Countries.csv`, taken from the repository CountryInformation), which is the single source of truth for it.

## Example

![The widget closed, showing the currently chosen culture](Other/Reference/Technical/Images/CultureSelectorClosed.png)
![The widget with its dropdown open, listing the four cultures of the example below](Other/Reference/Technical/Images/CultureSelectorOpen.png)

The closed control always shows the label of the currently chosen culture.
Tapping it opens a dropdown which lists the label of every culture that was passed in - this is the native behavior of the underlying material-widgets and needs no further code.

## Requirements

- Flutter 3.47 or newer
- [material_ui](https://pub.dev/packages/material_ui) in exactly version 1.13.0, because the package pins this version: the widget is built on the material-library of this package and not on `package:flutter/material.dart` of the Flutter-SDK. The two are separate copies of the material-library whose types (`MaterialApp`, `Theme`, `ThemeMode`, ...) do not mix, so the application has to use `package:material_ui/material_ui.dart` as well
- Material design (the widget is built on `DropdownButton` and `InputDecorator`)

## Installation

The package is published at [pub.dev/packages/mat_culture_selector](https://pub.dev/packages/mat_culture_selector).

```text
flutter pub add mat_culture_selector
```

## Usage

### 1. Enable Material Design once

The widget is built on Material Design, so the application has to be a material-application.
That is the case as soon as its widget-tree is below a `MaterialApp`:

```dart
MaterialApp(
  theme: ThemeData(colorSchemeSeed: Colors.blue),
  home: const MyPage(),
)
```

### 2. Use the widget

The closed control always shows the label of the currently chosen culture; tapping it opens a dropdown with the label of every culture that was passed in.
Like every other material form-field the widget takes the width it is given, so it is placed somewhere with a bounded width (here a `SizedBox`):

```dart
import 'package:material_ui/material_ui.dart';
import 'package:mat_culture_selector/mat_culture_selector.dart';

class Toolbar extends StatefulWidget {
  const Toolbar({super.key});

  @override
  State<Toolbar> createState() => _ToolbarState();
}

class _ToolbarState extends State<Toolbar> {
  static const List<MatCultureOption> _cultures = <MatCultureOption>[
    MatCultureOption(culture: 'en-GB', label: 'English (UK)'),
    MatCultureOption(culture: 'de', label: 'German'),
    MatCultureOption(culture: 'de-AT', label: 'German (Austria)'),
    MatCultureOption(culture: 'fr', label: 'French'),
  ];

  String? _chosenCulture;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: MatCultureSelector(
        cultures: _cultures,
        selectedCulture: _chosenCulture,
        onCultureSelected: _onCultureSelected,
      ),
    );
  }

  void _onCultureSelected(String culture) {
    setState(() {
      _chosenCulture = culture;
    });
    // for example: switch the locale of the application
  }
}
```

### 3. Parameters

| Name                | Type                     | Default    | Description                                                                                                                                                                                                                                                                                                     |
| ------------------- | ------------------------ | ---------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `cultures`          | `List<MatCultureOption>` | (required) | The cultures the user can choose from. Each entry has a `culture` (the identifier, for example `'en-GB'`) and a `label` (the text shown for it, typically the language-name in English, for example `'English (UK)'`). The entries are shown in the given order and their `culture`-values have to be distinct. |
| `onCultureSelected` | `ValueChanged<String>`   | (required) | Called with the `culture` of the entry the user chose.                                                                                                                                                                                                                                                          |
| `selectedCulture`   | `String?`                | `null`     | The `culture` of the entry which is preselected. A value which is not part of `cultures` is treated as "nothing is chosen".                                                                                                                                                                                     |
| `label`             | `String?`                | `null`     | The label of the control itself. If it is null then the translated default-text "Culture" is shown (see [Translations](#translations)).                                                                                                                                                                         |

Both which cultures are offered and which text is shown for each of them are decided entirely by the caller - the widget itself does not hard-code any real-world culture; `allCultures` is only data which the caller can pass.
It also does not apply the chosen culture anywhere itself (neither to the locale of the application, nor to a translation-package, nor to a persisted setting): which mechanism an application uses to switch its locale is its own decision.

## Translations

The default-texts of the widget (the label "Culture") are translated into every culture of the list which ScriptCollection's `GeneralUtilities.get_common_supported_ui_languages_for_flutter(True)` defines.
They are generated by `flutter gen-l10n` into the class `MatCultureSelectorLocalizations`, so an application which shows the widget registers its delegate:

```dart
MaterialApp(
  localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
    MatCultureSelectorLocalizations.delegate,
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

## Example-application

The package contains a small application which shows the widget (`mat_culture_selector/example`).
It is started with `flutter run` in that folder, or with `task rdmatculture` from the root of the repository.

## Further information

- The reference of this codeunit is documented in [index.md](./Other/Reference/ReferenceContent/index.md).
- Which requirements have to be fulfilled to run the scripts of this codeunit is documented in [Hints.md](./Other/Reference/ReferenceContent/Hints.md).
- How this codeunit is built is documented in [HowToBuild.md](./Other/Reference/ReferenceContent/HowToBuild.md).

## License

See the [license](../License.txt) of the repository.

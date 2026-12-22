// coverage:ignore-file
// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mat_darkmode_toggle_button_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class MatDarkmodeToggleButtonLocalizationsFr
    extends MatDarkmodeToggleButtonLocalizations {
  MatDarkmodeToggleButtonLocalizationsFr([String locale = 'fr'])
    : super(locale);

  @override
  String get semanticsLabel => 'Color scheme';

  @override
  String get lightLabel => 'Light';

  @override
  String get systemLabel => 'System';

  @override
  String get darkLabel => 'Dark';
}

/// The translations for French, as used in Canada (`fr_CA`).
class MatDarkmodeToggleButtonLocalizationsFrCa
    extends MatDarkmodeToggleButtonLocalizationsFr {
  MatDarkmodeToggleButtonLocalizationsFrCa() : super('fr_CA');

  @override
  String get semanticsLabel => 'Color scheme';

  @override
  String get lightLabel => 'Light';

  @override
  String get systemLabel => 'System';

  @override
  String get darkLabel => 'Dark';
}

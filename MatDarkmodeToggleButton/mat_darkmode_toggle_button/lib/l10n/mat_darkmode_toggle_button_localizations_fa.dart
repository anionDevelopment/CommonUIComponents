// coverage:ignore-file
// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mat_darkmode_toggle_button_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class MatDarkmodeToggleButtonLocalizationsFa
    extends MatDarkmodeToggleButtonLocalizations {
  MatDarkmodeToggleButtonLocalizationsFa([String locale = 'fa'])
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

/// The translations for Persian, as used in Afghanistan (`fa_AF`).
class MatDarkmodeToggleButtonLocalizationsFaAf
    extends MatDarkmodeToggleButtonLocalizationsFa {
  MatDarkmodeToggleButtonLocalizationsFaAf() : super('fa_AF');

  @override
  String get semanticsLabel => 'Color scheme';

  @override
  String get lightLabel => 'Light';

  @override
  String get systemLabel => 'System';

  @override
  String get darkLabel => 'Dark';
}

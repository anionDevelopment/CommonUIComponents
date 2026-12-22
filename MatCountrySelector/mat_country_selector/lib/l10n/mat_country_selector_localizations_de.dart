// coverage:ignore-file
// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mat_country_selector_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class MatCountrySelectorLocalizationsDe
    extends MatCountrySelectorLocalizations {
  MatCountrySelectorLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get label => 'Country';
}

/// The translations for German, as used in Austria (`de_AT`).
class MatCountrySelectorLocalizationsDeAt
    extends MatCountrySelectorLocalizationsDe {
  MatCountrySelectorLocalizationsDeAt() : super('de_AT');

  @override
  String get label => 'Country';
}

/// The translations for German, as used in Switzerland (`de_CH`).
class MatCountrySelectorLocalizationsDeCh
    extends MatCountrySelectorLocalizationsDe {
  MatCountrySelectorLocalizationsDeCh() : super('de_CH');

  @override
  String get label => 'Country';
}

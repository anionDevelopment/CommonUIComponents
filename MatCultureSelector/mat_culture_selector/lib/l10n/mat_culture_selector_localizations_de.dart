// coverage:ignore-file
// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mat_culture_selector_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class MatCultureSelectorLocalizationsDe
    extends MatCultureSelectorLocalizations {
  MatCultureSelectorLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get label => 'Culture';
}

/// The translations for German, as used in Austria (`de_AT`).
class MatCultureSelectorLocalizationsDeAt
    extends MatCultureSelectorLocalizationsDe {
  MatCultureSelectorLocalizationsDeAt() : super('de_AT');

  @override
  String get label => 'Culture';
}

/// The translations for German, as used in Switzerland (`de_CH`).
class MatCultureSelectorLocalizationsDeCh
    extends MatCultureSelectorLocalizationsDe {
  MatCultureSelectorLocalizationsDeCh() : super('de_CH');

  @override
  String get label => 'Culture';
}

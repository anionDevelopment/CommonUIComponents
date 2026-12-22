// coverage:ignore-file
// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mat_culture_selector_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class MatCultureSelectorLocalizationsFr
    extends MatCultureSelectorLocalizations {
  MatCultureSelectorLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get label => 'Culture';
}

/// The translations for French, as used in Canada (`fr_CA`).
class MatCultureSelectorLocalizationsFrCa
    extends MatCultureSelectorLocalizationsFr {
  MatCultureSelectorLocalizationsFrCa() : super('fr_CA');

  @override
  String get label => 'Culture';
}

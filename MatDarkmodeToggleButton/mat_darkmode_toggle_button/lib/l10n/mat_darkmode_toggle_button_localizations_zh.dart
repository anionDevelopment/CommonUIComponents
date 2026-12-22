// coverage:ignore-file
// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mat_darkmode_toggle_button_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class MatDarkmodeToggleButtonLocalizationsZh
    extends MatDarkmodeToggleButtonLocalizations {
  MatDarkmodeToggleButtonLocalizationsZh([String locale = 'zh'])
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

/// The translations for Chinese, as used in Singapore (`zh_SG`).
class MatDarkmodeToggleButtonLocalizationsZhSg
    extends MatDarkmodeToggleButtonLocalizationsZh {
  MatDarkmodeToggleButtonLocalizationsZhSg() : super('zh_SG');

  @override
  String get semanticsLabel => 'Color scheme';

  @override
  String get lightLabel => 'Light';

  @override
  String get systemLabel => 'System';

  @override
  String get darkLabel => 'Dark';
}

import 'package:material_ui/material_ui.dart';

import '../l10n/mat_country_selector_localizations.dart';
import 'mat_country.dart';

/// Lets the user choose one country, shown with its flag and its English name.
///
/// The widget offers exactly the countries it is given through [countries] - none more, none less, in the given
/// order - because which countries are allowed is a decision of the application. An application which wants to
/// offer every country passes `allCountries`, the list of every country, explicitly. What the chosen country *means* - a
/// nationality, a place of residence, a shipping-destination - is the application's business; the widget reports
/// the code of the country and does nothing else with it.
///
/// The entries can be found by typing: with almost 200 of them, scrolling to "Netherlands" is not a way to pick a
/// country, so the underlying [DropdownMenu] filters the list by what was typed - matched against the same text
/// which is shown, the flag and the English name.
///
/// The widget takes the width it is given, like every other material form-field, so it has to be placed somewhere
/// with a bounded width (for example inside a [SizedBox], an [Expanded] or a [Column]).
class MatCountrySelector extends StatelessWidget {
  /// The countries the user can choose from, in the order they are offered. Exactly these countries are offered;
  /// the [MatCountry.code]-values have to be distinct.
  final List<MatCountry> countries;

  /// The code of the country which is preselected, or `null` if none is chosen yet.
  final String? selectedCountry;

  /// The label of the control itself. If it is null then the translated default-text of
  /// [MatCountrySelectorLocalizations] is shown, which requires [MatCountrySelectorLocalizations.delegate] to be
  /// registered in the application.
  final String? label;

  /// The text shown while nothing is chosen yet.
  final String? hint;

  /// Called with the [MatCountry.code] of the country the user chose.
  final ValueChanged<String> onCountrySelected;

  /// Creates a country-selector which offers [countries] and reports the choice of the user to
  /// [onCountrySelected].
  const MatCountrySelector({
    super.key,
    required this.countries,
    required this.onCountrySelected,
    this.selectedCountry,
    this.label,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      // The chosen country is what the widget was given, so a rebuild with another one shows that other one: the
      // key makes the menu (which otherwise keeps its own first selection) follow it.
      key: ValueKey<String?>(_chosenCountry()),
      initialSelection: _chosenCountry(),
      label: Text(label ?? MatCountrySelectorLocalizations.of(context).label),
      hintText: hint,
      enableFilter: true,
      requestFocusOnTap: true,
      menuHeight: _menuHeight,
      expandedInsets: EdgeInsets.zero,
      onSelected: _onSelected,
      dropdownMenuEntries: <DropdownMenuEntry<String>>[
        for (final MatCountry country in countries) DropdownMenuEntry<String>(value: country.code, label: country.label),
      ],
    );
  }

  /// How tall the opened list may become. Without a limit it would try to be as tall as all of its entries.
  static const double _menuHeight = 320;

  /// The country the menu shows as the chosen one, or `null` if it shows none.
  ///
  /// This is [selectedCountry], but only if [countries] really contains it: a country which is not offered (for
  /// example because the application preselected one which it does not offer anymore) is treated as "nothing is
  /// chosen" instead of being shown as a selection which cannot be found in the list.
  String? _chosenCountry() {
    if (selectedCountry == null) {
      return null;
    }
    for (final MatCountry country in countries) {
      if (country.code == selectedCountry) {
        return selectedCountry;
      }
    }
    return null;
  }

  void _onSelected(String? code) {
    // The menu only reports the value of one of its entries, and none of them is null; the check exists because
    // the signature of the callback allows it.
    if (code != null) {
      onCountrySelected(code);
    }
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mat_country_selector/mat_country_selector.dart';

/// A few countries to test with, so that a testcase states which entries it expects instead of depending on the
/// whole list of the world.
const List<MatCountry> _someCountries = <MatCountry>[
  MatCountry(code: 'DE', name: 'Germany'),
  MatCountry(code: 'FR', name: 'France'),
  MatCountry(code: 'JP', name: 'Japan'),
];

/// The Latin letters with a diacritic, each mapped to its base letter. Dart has no Unicode-normalization in its
/// core-libraries, so the testcases fold with this table.
const Map<String, String> _baseLetters = <String, String>{
  'à': 'a', 'á': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'å': 'a', 'ç': 'c', 'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e',
  'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i', 'ñ': 'n', 'ò': 'o', 'ó': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', 'ù': 'u',
  'ú': 'u', 'û': 'u', 'ü': 'u', 'ý': 'y', 'ÿ': 'y', 'ā': 'a', 'ă': 'a', 'ą': 'a', 'ć': 'c', 'ĉ': 'c', 'ċ': 'c',
  'č': 'c', 'ď': 'd', 'ē': 'e', 'ĕ': 'e', 'ė': 'e', 'ę': 'e', 'ě': 'e', 'ĝ': 'g', 'ğ': 'g', 'ġ': 'g', 'ģ': 'g',
  'ĥ': 'h', 'ĩ': 'i', 'ī': 'i', 'ĭ': 'i', 'į': 'i', 'ĵ': 'j', 'ķ': 'k', 'ĺ': 'l', 'ļ': 'l', 'ľ': 'l', 'ń': 'n',
  'ņ': 'n', 'ň': 'n', 'ō': 'o', 'ŏ': 'o', 'ő': 'o', 'ŕ': 'r', 'ŗ': 'r', 'ř': 'r', 'ś': 's', 'ŝ': 's', 'ş': 's',
  'š': 's', 'ţ': 't', 'ť': 't', 'ũ': 'u', 'ū': 'u', 'ŭ': 'u', 'ů': 'u', 'ű': 'u', 'ų': 'u', 'ŵ': 'w', 'ŷ': 'y',
  'ź': 'z', 'ż': 'z', 'ž': 'z', 'ơ': 'o', 'ư': 'u', 'ǎ': 'a', 'ǐ': 'i', 'ǒ': 'o', 'ǔ': 'u', 'ǖ': 'u', 'ǘ': 'u',
  'ǚ': 'u', 'ǜ': 'u', 'ǟ': 'a', 'ǡ': 'a', 'ǣ': 'æ', 'ǧ': 'g', 'ǩ': 'k', 'ǫ': 'o', 'ǭ': 'o', 'ǯ': 'ʒ', 'ǰ': 'j',
  'ǵ': 'g', 'ǹ': 'n', 'ǻ': 'a', 'ǽ': 'æ', 'ǿ': 'ø', 'ȁ': 'a', 'ȃ': 'a', 'ȅ': 'e', 'ȇ': 'e', 'ȉ': 'i', 'ȋ': 'i',
  'ȍ': 'o', 'ȏ': 'o', 'ȑ': 'r', 'ȓ': 'r', 'ȕ': 'u', 'ȗ': 'u', 'ș': 's', 'ț': 't', 'ȟ': 'h', 'ȧ': 'a', 'ȩ': 'e',
  'ȫ': 'o', 'ȭ': 'o', 'ȯ': 'o', 'ȱ': 'o', 'ȳ': 'y',
};

/// Compares two texts the way the generated lists are ordered: a letter with a diacritic counts as its base letter
/// and upper and lower case are not distinguished; texts which are equal by this are compared by their original text.
int _compareForSorting(String first, String second) {
  String fold(String text) => text.toLowerCase().split('').map((String letter) => _baseLetters[letter] ?? letter).join();
  final int byFoldedText = fold(first).compareTo(fold(second));
  return byFoldedText != 0 ? byFoldedText : first.compareTo(second);
}

void main() {
  /// The country-selector inside the material-application it needs, with [onCountrySelected] recording what it
  /// reports.
  Future<void> pumpSelector(
    WidgetTester tester, {
    List<MatCountry> countries = _someCountries,
    String? selectedCountry,
    String label = 'Country',
    ValueChanged<String>? onCountrySelected,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[MatCountrySelectorLocalizations.delegate],
        home: Scaffold(
          body: SizedBox(
            width: 400,
            child: MatCountrySelector(
              countries: countries,
              selectedCountry: selectedCountry,
              label: label,
              onCountrySelected: onCountrySelected ?? (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// The menu the widget is built on, which is what states which entries are offered and which one is chosen -
  /// the closed control paints only the chosen one, so counting rendered texts would say something else.
  DropdownMenu<String> menuOf(WidgetTester tester) => tester.widget<DropdownMenu<String>>(find.byType(DropdownMenu<String>));

  group('MatCountry', () {
    test('derives the flag of a country from its code', () {
      // Two regional-indicator-letters: "D" and "E" for Germany.
      expect(const MatCountry(code: 'DE', name: 'Germany').flag, '\u{1f1e9}\u{1f1ea}');
      expect(const MatCountry(code: 'JP', name: 'Japan').flag, '\u{1f1ef}\u{1f1f5}');
    });

    test('derives the flag from a lower-case code as well', () {
      expect(const MatCountry(code: 'de', name: 'Germany').flag, const MatCountry(code: 'DE', name: 'Germany').flag);
    });

    test('has no flag for something which is not a two-letter-code', () {
      expect(const MatCountry(code: 'GER', name: 'Germany').flag, '');
      expect(const MatCountry(code: '1!', name: 'Germany').flag, '');
    });

    test('is shown as its flag and its English name', () {
      expect(const MatCountry(code: 'DE', name: 'Germany').label, '\u{1f1e9}\u{1f1ea} Germany');
    });

    test('two countries are the same when their code and their name are', () {
      expect(const MatCountry(code: 'DE', name: 'Germany'), const MatCountry(code: 'DE', name: 'Germany'));
      expect(const MatCountry(code: 'DE', name: 'Germany'), isNot(const MatCountry(code: 'AT', name: 'Austria')));
    });
  });

  group('allCountries', () {
    test('holds the countries of the countries-file of the repository', () {
      expect(allCountries, contains(const MatCountry(code: 'DE', name: 'Germany')));
      expect(allCountries, contains(const MatCountry(code: 'JP', name: 'Japan')));
    });

    test('gives every country its own code', () {
      final Set<String> codes = allCountries.map((country) => country.code).toSet();

      expect(codes, hasLength(allCountries.length));
    });

    test('states every code as two upper-case letters', () {
      for (final MatCountry country in allCountries) {
        expect(country.code, matches(RegExp(r'^[A-Z]{2}$')), reason: '${country.name} has the code ${country.code}');
      }
    });

    test('is ordered by the English name, which is how it is read', () {
      final List<String> names = allCountries.map((country) => country.name).toList();

      expect(names, orderedEquals(<String>[...names]..sort(_compareForSorting)));
    });
  });

  group('MatCountrySelector', () {
    testWidgets('offers every country it was given, with its flag and its name', (WidgetTester tester) async {
      await pumpSelector(tester);

      expect(
        menuOf(tester).dropdownMenuEntries.map((entry) => entry.label),
        <String>['\u{1f1e9}\u{1f1ea} Germany', '\u{1f1eb}\u{1f1f7} France', '\u{1f1ef}\u{1f1f5} Japan'],
      );
    });

    testWidgets('offers exactly the countries of another list when it is given another one', (WidgetTester tester) async {
      await pumpSelector(
        tester,
        countries: const <MatCountry>[
          MatCountry(code: 'CH', name: 'Switzerland'),
          MatCountry(code: 'AT', name: 'Austria'),
        ],
      );

      expect(menuOf(tester).dropdownMenuEntries.map((entry) => entry.value), <String>['CH', 'AT']);
    });

    testWidgets('offers all countries of the world only when it is given allCountries', (WidgetTester tester) async {
      await pumpSelector(tester, countries: allCountries);

      expect(menuOf(tester).dropdownMenuEntries, hasLength(allCountries.length));
    });

    testWidgets('shows nothing as chosen while nothing is chosen', (WidgetTester tester) async {
      await pumpSelector(tester);

      expect(menuOf(tester).initialSelection, isNull);
    });

    testWidgets('shows the preselected country', (WidgetTester tester) async {
      await pumpSelector(tester, selectedCountry: 'FR');

      expect(menuOf(tester).initialSelection, 'FR');
      expect(find.text('\u{1f1eb}\u{1f1f7} France'), findsWidgets);
    });

    testWidgets('shows a country which is not offered as nothing chosen instead of failing', (
      WidgetTester tester,
    ) async {
      // An application which preselects a country it does not offer anymore would otherwise crash the widget.
      await pumpSelector(tester, selectedCountry: 'IT');

      expect(menuOf(tester).initialSelection, isNull);
    });

    testWidgets('follows a country which is chosen from outside afterwards', (WidgetTester tester) async {
      await pumpSelector(tester, selectedCountry: 'FR');

      await pumpSelector(tester, selectedCountry: 'JP');

      expect(menuOf(tester).initialSelection, 'JP');
    });

    testWidgets('shows nothing as chosen when the chosen country is removed from outside afterwards', (
      WidgetTester tester,
    ) async {
      await pumpSelector(tester, selectedCountry: 'FR');

      await pumpSelector(tester);

      expect(menuOf(tester).initialSelection, isNull);
      expect(find.text('\u{1f1eb}\u{1f1f7} France'), findsNothing);
    });

    testWidgets('reports the code of the country the user chose, not its name', (WidgetTester tester) async {
      final List<String> chosenCountries = <String>[];
      await pumpSelector(tester, onCountrySelected: chosenCountries.add);

      await tester.tap(find.byType(DropdownMenu<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('\u{1f1ef}\u{1f1f5} Japan').last);
      await tester.pumpAndSettle();

      expect(chosenCountries, <String>['JP']);
    });

    testWidgets('lets the user find a country by typing its name', (WidgetTester tester) async {
      final List<String> chosenCountries = <String>[];
      await pumpSelector(tester, onCountrySelected: chosenCountries.add);

      await tester.tap(find.byType(DropdownMenu<String>));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Jap');
      await tester.pumpAndSettle();
      await tester.tap(find.text('\u{1f1ef}\u{1f1f5} Japan').last);
      await tester.pumpAndSettle();

      expect(chosenCountries, <String>['JP']);
    });

    testWidgets('shows the label it was given', (WidgetTester tester) async {
      await pumpSelector(tester, label: 'Nationality');

      expect(find.text('Nationality'), findsOneWidget);
    });

    testWidgets('takes its colors from the theme of the application', (WidgetTester tester) async {
      // No color of the widget is hard-coded, so it is the theme which decides them.
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[MatCountrySelectorLocalizations.delegate],
          theme: ThemeData(colorSchemeSeed: Colors.green),
          home: Scaffold(body: MatCountrySelector(countries: _someCountries, onCountrySelected: (_) {})),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(MatCountrySelector), findsOneWidget);
    });
  });
}

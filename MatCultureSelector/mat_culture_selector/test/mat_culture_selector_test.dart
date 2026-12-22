import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mat_culture_selector/mat_culture_selector.dart';

/// The cultures the testcases offer. Which cultures these are does not matter for the widget - it is the caller
/// who decides that - so they are only an example of a list which contains a language with and without a region.
const List<MatCultureOption> _cultures = <MatCultureOption>[
  MatCultureOption(culture: 'en-GB', label: 'English (UK)'),
  MatCultureOption(culture: 'de', label: 'German'),
  MatCultureOption(culture: 'de-AT', label: 'German (Austria)'),
  MatCultureOption(culture: 'fr', label: 'French'),
];

/// Builds an application which shows nothing but the culture-selector under test.
Widget _applicationWith({
  required ValueChanged<String> onCultureSelected,
  String? selectedCulture,
  String? label,
  List<MatCultureOption> cultures = _cultures,
}) {
  return MaterialApp(
    localizationsDelegates: const <LocalizationsDelegate<dynamic>>[MatCultureSelectorLocalizations.delegate],
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: 320,
          child: MatCultureSelector(
            cultures: cultures,
            selectedCulture: selectedCulture,
            label: label ?? 'Culture',
            onCultureSelected: onCultureSelected,
          ),
        ),
      ),
    ),
  );
}

/// Opens the dropdown of the culture-selector which is currently shown.
Future<void> _openDropdown(WidgetTester tester) async {
  await tester.tap(find.byType(DropdownButton<String>));
  await tester.pumpAndSettle();
}

/// The dropdown the culture-selector is built on. The state which is asserted through it (which value it shows and
/// which entries it offers) is not readable from the rendered text alone: a dropdown builds all of its entries
/// even while it is closed and only paints the chosen one.
DropdownButton<String> _dropdownOf(WidgetTester tester) {
  return tester.widget<DropdownButton<String>>(find.byType(DropdownButton<String>));
}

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
  group('allCultures', () {
    test('holds every language on its own', () {
      expect(allCultures, contains(const MatCultureOption(culture: 'de', label: 'German')));
      expect(allCultures, contains(const MatCultureOption(culture: 'en', label: 'English')));
      expect(allCultures, contains(const MatCultureOption(culture: 'ar', label: 'Arabic')));
    });

    test('holds the common combinations of a language and a country', () {
      expect(allCultures, contains(const MatCultureOption(culture: 'ar-DZ', label: 'Arabic (Algeria)')));
      expect(allCultures, contains(const MatCultureOption(culture: 'es-AR', label: 'Spanish (Argentina)')));
      expect(allCultures, contains(const MatCultureOption(culture: 'de-AT', label: 'German (Austria)')));
    });

    test('gives every culture its own identifier', () {
      final Set<String> identifiers = allCultures.map((MatCultureOption option) => option.culture).toSet();

      expect(identifiers, hasLength(allCultures.length));
    });

    test('is ordered by the label, which is how it is read', () {
      final List<String> labels = allCultures.map((MatCultureOption option) => option.label).toList();

      expect(labels, orderedEquals(<String>[...labels]..sort(_compareForSorting)));
    });
  });

  testWidgets('offers exactly allCultures when it is given allCultures', (WidgetTester tester) async {
    await tester.pumpWidget(_applicationWith(onCultureSelected: (_) {}, cultures: allCultures));

    final List<DropdownMenuItem<String>> entries = _dropdownOf(tester).items!;
    expect(entries.map((DropdownMenuItem<String> entry) => entry.value).toList(), allCultures.map((MatCultureOption option) => option.culture).toList());
  });

  testWidgets('offers one entry per provided culture, in the given order', (WidgetTester tester) async {
    await tester.pumpWidget(_applicationWith(onCultureSelected: (_) {}));

    final List<DropdownMenuItem<String>> entries = _dropdownOf(tester).items!;
    expect(entries.map((DropdownMenuItem<String> entry) => entry.value).toList(), <String>['en-GB', 'de', 'de-AT', 'fr']);
    expect(entries.map((DropdownMenuItem<String> entry) => (entry.child as Text).data).toList(), <String>['English (UK)', 'German', 'German (Austria)', 'French']);
  });

  testWidgets('shows the label of every provided culture when the dropdown is open', (WidgetTester tester) async {
    await tester.pumpWidget(_applicationWith(onCultureSelected: (_) {}));

    await _openDropdown(tester);

    for (final MatCultureOption culture in _cultures) {
      expect(find.text(culture.label), findsWidgets, reason: 'The label "${culture.label}" is not shown.');
    }
  });

  testWidgets('shows the preselected culture', (WidgetTester tester) async {
    await tester.pumpWidget(_applicationWith(onCultureSelected: (_) {}, selectedCulture: 'de-AT'));

    expect(_dropdownOf(tester).value, 'de-AT');
  });

  testWidgets('shows no culture as chosen if the preselected culture is not offered', (WidgetTester tester) async {
    await tester.pumpWidget(_applicationWith(onCultureSelected: (_) {}, selectedCulture: 'it'));

    expect(_dropdownOf(tester).value, isNull);
  });

  testWidgets('shows no culture as chosen when the preselected culture is removed afterwards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_applicationWith(onCultureSelected: (_) {}, selectedCulture: 'de-AT'));

    await tester.pumpWidget(_applicationWith(onCultureSelected: (_) {}));

    expect(_dropdownOf(tester).value, isNull);
  });

  testWidgets('reports the culture-identifier of the culture the user chose', (WidgetTester tester) async {
    final List<String> chosenCultures = <String>[];
    await tester.pumpWidget(_applicationWith(onCultureSelected: chosenCultures.add));

    await _openDropdown(tester);
    // The label exists twice while the dropdown is open: once in the closed control (which builds all entries and
    // only paints the chosen one) and once in the open dropdown. The last one is the one of the open dropdown.
    await tester.tap(find.text('German (Austria)').last);
    await tester.pumpAndSettle();

    expect(chosenCultures, <String>['de-AT']);
  });

  testWidgets('shows the given label', (WidgetTester tester) async {
    await tester.pumpWidget(_applicationWith(onCultureSelected: (_) {}, label: 'Sprache'));

    expect(find.text('Sprache'), findsOneWidget);
  });

  testWidgets('shows "Culture" as label if none was given', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[MatCultureSelectorLocalizations.delegate],
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 320,
              child: MatCultureSelector(cultures: _cultures, onCultureSelected: (_) {}),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Culture'), findsOneWidget);
  });
}

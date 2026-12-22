## Why

`allCountries` existed twice, as hand-maintained lists in `NgxCountrySelector` and `MatCountrySelector`, which can drift apart from each other and from reality. The list of countries is maintained in the repository CountryInformation, so this repository takes it from there.

## What Changes

- `<repository>/Other/Scripts/UpdateDependencies.py` downloads `Countries.csv`, `CommonForeignLanguagesInCountries.csv` and `Languages.csv` of the repository CountryInformation into `<repository>/Other/Resources/CountryInformation` and replaces the existing files.
- `<codeunit>/Other/UpdateDependencies.py` of `NgxCountrySelector` and `MatCountrySelector` regenerates `allCountries` from that file (`src/lib/all-countries.ts` respectively `lib/src/all_countries.dart`).
- **BREAKING** The content of `allCountries` changes from the 249 entries of ISO 3166-1 (including dependent territories like "American Samoa" or "Antarctica") to the 194 entries of the countries-file, with its english names (for example "Bolivia" instead of "Bolivia (Plurinational State of)").
- Tests no longer assert a hard-coded number of countries.

## Capabilities

### New Capabilities

- `all-countries`: Copy of the country-information and regeneration of the list of every country from it.

### Modified Capabilities

- `selector-entries`: The scenario "All countries are wanted" no longer refers to ISO 3166-1.

## Impact

- `Other/Scripts/UpdateDependencies.py`, `Other/Resources/CountryInformation`.
- `NgxCountrySelector` and `MatCountrySelector`: `UpdateDependencies.py`, generated `allCountries`, tests, readmes.
- The visual-regression-baselines of `NgxCountrySelector` which show the opened list (the demo passes `allCountries`) have to be regenerated.

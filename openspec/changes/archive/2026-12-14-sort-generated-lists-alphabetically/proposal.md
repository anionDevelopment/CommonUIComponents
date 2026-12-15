## Why

The generated lists `allCountries` and `allCultures` were ordered by the unicode-code-points of their display texts. That puts every letter with a diacritic behind all plain letters ("Māori" behind "Mongolian", "Türkiye" behind "Tuvalu"), which is not what a reader expects.

## What Changes

- The generators of `NgxCountrySelector`, `MatCountrySelector`, `NgxCultureSelector` and `MatCultureSelector` order the entries by their display text with letters with diacritics counted as their base letter and without distinguishing upper and lower case; ties are ordered by the original text.
- The tests check exactly this order.

## Capabilities

### New Capabilities

(none)

### Modified Capabilities

- `all-countries`: Order of `allCountries`.
- `all-cultures`: Order of `allCultures`.

## Impact

- `Other/UpdateDependencies.py`, generated list and tests of the four code-units. The order of some entries of `allCountries` and `allCultures` changes.

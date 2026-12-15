## ADDED Requirements

### Requirement: `allCountries` is ordered alphabetically by its display text

The entries of `allCountries` SHALL be ordered alphabetically by their english name: a letter with a diacritic SHALL count as its base letter and upper and lower case SHALL NOT be distinguished. Entries which are equal by this SHALL be ordered by their original text, so that the order does not depend on the locale of the machine which generates the list.

#### Scenario: A display text contains a letter with a diacritic

- **WHEN** `allCountries` contains entries with the display texts "Tunisia", "Türkiye" and "Turkmenistan"
- **THEN** they are ordered "Tunisia", "Türkiye", "Turkmenistan", because "Türkiye" is ordered like "Turkiye"

#### Scenario: The list is generated on another machine

- **WHEN** `allCountries` is generated on machines with different locales
- **THEN** the order of its entries is the same on all of them

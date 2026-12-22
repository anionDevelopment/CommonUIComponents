## ADDED Requirements

### Requirement: `allCultures` is ordered alphabetically by its display text

The entries of `allCultures` SHALL be ordered alphabetically by their label: a letter with a diacritic SHALL count as its base letter and upper and lower case SHALL NOT be distinguished. Entries which are equal by this SHALL be ordered by their original text, so that the order does not depend on the locale of the machine which generates the list.

#### Scenario: A display text contains a letter with a diacritic

- **WHEN** `allCultures` contains entries with the display texts "Maltese", "Māori" and "Marshallese"
- **THEN** they are ordered "Maltese", "Māori", "Marshallese", because "Māori" is ordered like "Maori"

#### Scenario: The list is generated on another machine

- **WHEN** `allCultures` is generated on machines with different locales
- **THEN** the order of its entries is the same on all of them

# all-countries Specification

## Purpose

States where the list of every country (`allCountries`) of the country-selectors comes from: from a copy of the country-information of the repository CountryInformation, which is the single source of truth for it, so that the lists of all code-units are the same and are not maintained by hand.

## Requirements

### Requirement: The country-information of the repository is a copy of the repository CountryInformation

The folder `<repository>/Other/Resources/CountryInformation` SHALL contain copies of the files `Countries.csv`, `CommonForeignLanguagesInCountries.csv` and `Languages.csv` of the folder `https://raw.githubusercontent.com/anionDevelopment/CountryInformation/refs/heads/main/CountryInformation/Other/Resources/Data`.

#### Scenario: The dependencies of the repository are updated

- **WHEN** `<repository>/Other/Scripts/UpdateDependencies.py` runs
- **THEN** each of the three files is downloaded from the repository CountryInformation and replaces its copy in `<repository>/Other/Resources/CountryInformation`

#### Scenario: The build runs

- **WHEN** the code-units are built
- **THEN** the files in `<repository>/Other/Resources/CountryInformation` are not downloaded and not changed

### Requirement: The countries-file is the single source of truth for every country

The file `<repository>/Other/Resources/CountryInformation/Countries.csv` (the countries-file) SHALL be the single source of truth for the list of every country (`allCountries`) of all code-units of this repository.

#### Scenario: A code-unit needs every country

- **WHEN** a code-unit of this repository offers a list of every country
- **THEN** that list is derived from the countries-file and not from any other source

### Requirement: Every code-unit takes its list of every country from the countries-file

Every code-unit which offers a list of every country (`NgxCountrySelector` and `MatCountrySelector`) SHALL regenerate that list from the countries-file of the repository in its own `<codeunit>/Other/UpdateDependencies.py`, so that the list contains exactly the countries of the countries-file.

The list SHALL NOT be maintained by hand.

#### Scenario: The dependencies of a code-unit are updated

- **WHEN** `<codeunit>/Other/UpdateDependencies.py` of a country-selector runs
- **THEN** its `allCountries` contains exactly the countries of the countries-file, each with the two-letter-code and the English name given there, ordered by the English name

#### Scenario: A country is added to the countries-file

- **WHEN** the countries-file contains a country which `allCountries` of a code-unit does not contain yet
- **THEN** the next update of the dependencies adds it to `allCountries` of every country-selector

#### Scenario: A country is removed from the countries-file

- **WHEN** `allCountries` of a code-unit contains a country which the countries-file does not contain anymore
- **THEN** the next update of the dependencies removes it from `allCountries` of every country-selector

### Requirement: `allCountries` is ordered alphabetically by its display text

The entries of `allCountries` SHALL be ordered alphabetically by their English name: a letter with a diacritic SHALL count as its base letter and upper and lower case SHALL NOT be distinguished.
Entries which are equal by this SHALL be ordered by their original text, so that the order does not depend on the locale of the machine which generates the list.

#### Scenario: A display text contains a letter with a diacritic

- **WHEN** `allCountries` contains entries with the display texts "Tunisia", "Türkiye" and "Turkmenistan"
- **THEN** they are ordered "Tunisia", "Türkiye", "Turkmenistan", because "Türkiye" is ordered like "Turkiye"

#### Scenario: The list is generated on another machine

- **WHEN** `allCountries` is generated on machines with different locales
- **THEN** the order of its entries is the same on all of them

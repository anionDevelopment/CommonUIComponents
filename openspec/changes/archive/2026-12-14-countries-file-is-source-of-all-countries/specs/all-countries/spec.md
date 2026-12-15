## ADDED Requirements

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
- **THEN** its `allCountries` contains exactly the countries of the countries-file, each with the two-letter-code and the english name given there, ordered by the english name

#### Scenario: A country is added to the countries-file

- **WHEN** the countries-file contains a country which `allCountries` of a code-unit does not contain yet
- **THEN** the next update of the dependencies adds it to `allCountries` of every country-selector

#### Scenario: A country is removed from the countries-file

- **WHEN** `allCountries` of a code-unit contains a country which the countries-file does not contain anymore
- **THEN** the next update of the dependencies removes it from `allCountries` of every country-selector

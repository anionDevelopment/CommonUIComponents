## ADDED Requirements

### Requirement: The country-information of the repository is the single source of truth for every culture

The files `Languages.csv`, `CommonForeignLanguagesInCountries.csv` and `Countries.csv` in `<repository>/Other/Resources/CountryInformation` SHALL be the single source of truth for the list of every culture (`allCultures`) of all code-units of this repository.

#### Scenario: A code-unit needs every culture

- **WHEN** a code-unit of this repository offers a list of every culture
- **THEN** that list is derived from the country-information and not from any other source

### Requirement: Every culture-selector takes its list of every culture from the country-information

Every culture-selector (`NgxCultureSelector` and `MatCultureSelector`) SHALL export `allCultures` and SHALL regenerate it from the country-information in its own `<codeunit>/Other/UpdateDependencies.py`. The list SHALL NOT be maintained by hand.

#### Scenario: Every language is a culture

- **WHEN** `Languages.csv` contains the language "German" with the two-letter-code "de"
- **THEN** `allCultures` contains the culture "de" with the label "German"

#### Scenario: Every common combination of a language and a country is a culture

- **WHEN** `CommonForeignLanguagesInCountries.csv` assigns the language "spa" (two-letter-code "es", name "Spanish") to the country "AR" (name "Argentina" in `Countries.csv`)
- **THEN** `allCultures` contains the culture "es-AR" with the label "Spanish (Argentina)"

#### Scenario: Order of the cultures

- **WHEN** `allCultures` is generated
- **THEN** its entries are ordered by their label

#### Scenario: The country-information is inconsistent

- **WHEN** two languages share a two-letter-code, or a language or a country is referenced but not defined
- **THEN** the generation fails instead of producing a list with ambiguous or wrong entries

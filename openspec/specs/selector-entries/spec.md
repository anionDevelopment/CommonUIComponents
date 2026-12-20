# selector-entries Specification

## Purpose

States which entries the culture-selectors and the country-selectors of this repository offer.
Which cultures and which countries an application allows is a business-decision of that application, so a selector never decides on its own which entries it offers: it offers exactly the list it is given.

## Requirements

### Requirement: Every culture-selector shows exactly the given cultures

Every culture-selector of this repository (`NgxCultureSelector` and `MatCultureSelector`) SHALL offer exactly the cultures which the developer passes in as its culture-list-argument (`cultures`), in the given order.

The culture-list-argument SHALL be required.
A culture-selector SHALL NOT have a default-list or any other source of cultures of its own.

#### Scenario: A list of cultures is passed

- **WHEN** a developer passes the cultures "en-GB", "de" and "fr" to a culture-selector
- **THEN** the selector offers exactly these three cultures, in this order, and nothing else

#### Scenario: Another list of cultures is passed

- **WHEN** a developer passes a different list of cultures
- **THEN** the selector offers exactly the entries of that list

#### Scenario: All cultures are wanted

- **WHEN** a developer wants to offer every culture
- **THEN** the developer passes `allCultures` explicitly as culture-list-argument and the selector offers exactly these cultures

#### Scenario: No list of cultures is passed

- **WHEN** a developer uses a culture-selector without passing a culture-list-argument
- **THEN** the application does not compile instead of the selector offering cultures the developer did not pass

### Requirement: Every country-selector shows exactly the given countries

Every country-selector of this repository (`NgxCountrySelector` and `MatCountrySelector`) SHALL offer exactly the countries which the developer passes in as its country-list-argument (`countries`), in the given order.

The country-list-argument SHALL be required.
A country-selector SHALL NOT fall back to a default-list or any other source of countries of its own.

#### Scenario: A list of countries is passed

- **WHEN** a developer passes the countries "DE", "FR" and "JP" to a country-selector
- **THEN** the selector offers exactly these three countries, in this order, and nothing else

#### Scenario: All countries are wanted

- **WHEN** a developer wants to offer every country
- **THEN** the developer passes `allCountries` explicitly as country-list-argument and the selector offers exactly these countries

#### Scenario: The user filters by typing

- **WHEN** the user narrows the visible countries by typing a part of their name
- **THEN** only passed countries are visible, and after clearing the text all passed countries are visible again

#### Scenario: No list of countries is passed

- **WHEN** a developer uses a country-selector without passing a country-list-argument
- **THEN** the application does not compile instead of the selector offering countries the developer did not pass

# ui-components Specification

## Purpose

States which user-interface-components this repository contains, in which form each of them exists and which design all of them are built in.
It is what makes the repository one product instead of a folder of unrelated libraries: a component is offered to angular- and to flutter-applications alike, and both of them get the same control.

## Requirements

### Requirement: The repository contains one entry per user-interface-component

This repository SHALL contain the following user-interface-components:

- country-selector
- culture-selector
- darkmode-toggle-button

The list MAY be extended by further components whenever one is needed; a component which is added follows the requirements below like the ones which are already there.

#### Scenario: A component is added

- **WHEN** a further user-interface-component is developed in this repository
- **THEN** it is added to the list above and exists in the two code-units the next requirement demands

#### Scenario: A component is looked for

- **WHEN** an application needs one of the components of the list
- **THEN** it is part of this repository and does not have to be written again next to it

### Requirement: Every component exists as an angular- and as a flutter-code-unit

Every user-interface-component of this repository SHALL exist in exactly two code-units: one `Ngx`-code-unit whose build-artifact is an angular-component-library, and one `Mat`-code-unit whose build-artifact is a dart-library.

#### Scenario: A component is developed

- **WHEN** a user-interface-component of this repository is developed
- **THEN** both of its code-units exist, and each of them is published as the library of its platform

### Requirement: The two code-units of one component offer the same thing

The two code-units of one component SHALL offer the same thing as far as their platforms allow it: the same purpose, the same options, the same result.
Where a platform makes an exact equivalent impossible, the difference SHALL be a documented decision of that code-unit and not an accident.

#### Scenario: A component gains an option

- **WHEN** one code-unit of a component gains an option, a behavior or a default
- **THEN** the other code-unit of that component gains it as well, or states why its platform does not allow it

### Requirement: Every component can be set to no chosen value from code

Every user-interface-component of this repository which shows a chosen value SHALL offer the application a way to set it to "no value is chosen" from code, also after a value was chosen before.
A component which is in that state SHALL show none of its values as the chosen one.

#### Scenario: A component is set to no chosen value

- **WHEN** the application sets a component which shows a chosen value to "no value is chosen" from code
- **THEN** the component shows none of its values as the chosen one

### Requirement: A selector is set to no chosen value by passing no selected value

The country-selector and the culture-selector SHALL be set to the state "no value is chosen" by passing no selected value (`undefined` in the `Ngx`-code-unit, `null` in the `Mat`-code-unit).

#### Scenario: A selector is set to no chosen value

- **WHEN** a country-selector or a culture-selector which shows a chosen value gets no selected value passed
- **THEN** it shows no value as the chosen one

### Requirement: The darkmode-toggle-button is set to no chosen mode by setting its mode to null

The darkmode-toggle-button SHALL be set to the state "no value is chosen" by setting its mode to `null`.
While no mode is chosen the application SHALL follow the operating-system like in the mode `system`, and nothing SHALL be kept in the store of the mode.

#### Scenario: The darkmode-toggle-button is set to no chosen mode

- **WHEN** the mode of the darkmode-toggle-button is set to `null` from code
- **THEN** none of its three buttons is marked, the application follows the operating-system and no mode is stored

#### Scenario: The user chooses a mode while no mode is chosen

- **WHEN** the user chooses one of the three modes while no mode is chosen
- **THEN** that mode is the chosen one, exactly like when another mode was chosen before

### Requirement: Every code-unit uses Material Design

Every code-unit of this repository SHALL build its component in Material Design: the angular-ones on Angular Material, the flutter-ones on the material-widgets of Flutter.

A component SHALL take its colors, its typography and its density from the material-theme of the application which uses it, so that it looks like the rest of that application instead of bringing an appearance of its own.

#### Scenario: A component is built

- **WHEN** a component of this repository is built or changed
- **THEN** it is built on the material-widgets of its platform and uses no hard-coded colors

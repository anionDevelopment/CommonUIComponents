# Spec Delta

## ADDED Requirements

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

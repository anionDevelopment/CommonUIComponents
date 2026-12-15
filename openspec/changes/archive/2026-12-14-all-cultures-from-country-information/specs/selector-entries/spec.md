## MODIFIED Requirements

### Requirement: Every culture-selector shows exactly the given cultures

Every culture-selector of this repository (`NgxCultureSelector` and `MatCultureSelector`) SHALL offer exactly the cultures which the developer passes in as its culture-list-argument (`cultures`), in the given order.

The culture-list-argument SHALL be required. A culture-selector SHALL NOT have a default-list or any other source of cultures of its own.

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

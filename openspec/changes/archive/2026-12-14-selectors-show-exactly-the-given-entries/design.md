## Context

`NgxCountrySelectorComponent.countries` was `input<readonly NgxCountry[]>(allCountries)` and `MatCountrySelector.countries` defaulted to `allCountries`. The culture-selectors already require their list (`input.required` respectively `required this.cultures`).

## Goals / Non-Goals

**Goals:**

- The offered entries of every culture- and country-selector are exactly the list the developer passes.
- Not passing a list is a compile-time error, not a silent fallback.

**Non-Goals:**

- Removing `allCountries`; it stays available as data to pass explicitly.
- Validating the list (for example rejecting duplicate codes); the existing documented precondition "codes have to be distinct" stays as it is.
- Changing the type-to-filter-behavior of `MatCountrySelector`: filtering by what the user typed narrows the visible entries temporarily on request of the user, it does not change which entries the selector offers.

## Decisions

- Make the list-argument required instead of keeping a default. A default is exactly the case where the selector shows something the developer did not pass. A required argument lets the compiler (Angular template type-checking / Dart analyzer) enforce the requirement.
- Keep `allCountries` exported, so an application which wants every country states that explicitly with `[countries]="allCountries"` respectively `countries: allCountries`.

## Risks / Trade-offs

- Breaking change for applications which relied on the default -> documented in proposal and readmes; the migration is one argument.

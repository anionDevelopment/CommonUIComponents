## Why

A selector which decides on its own which entries it offers takes a decision away from the application that uses it: which cultures and which countries are allowed is a business-decision of that application. The culture-selectors already offer nothing but the cultures they are given, but the country-selectors fall back to `allCountries` (every country of ISO 3166-1) when no list is passed, so an application which forgets the argument silently offers every country of the world.

## What Changes

- New capability `selector-entries`: every culture-selector shows exactly the cultures, and every country-selector shows exactly the countries, which the developer passes in as list-argument - none added, none left out, none reordered.
- **BREAKING** `NgxCountrySelector`: the input `countries` becomes required (`input.required`) and has no default anymore.
- **BREAKING** `MatCountrySelector`: the parameter `countries` becomes `required` and has no default anymore.
- `allCountries` stays exported by both country-selector-libraries as data an application can pass explicitly.
- The culture-selectors (`NgxCultureSelector`, `MatCultureSelector`) already fulfill the requirement; only tests and documentation are checked.
- Demo-application, example-application, tests and readmes of the country-selectors pass the list explicitly.

## Capabilities

### New Capabilities

- `selector-entries`: The entries a culture- or a country-selector offers are exactly the ones passed in by the developer.

### Modified Capabilities

(none)

## Impact

- Code-units `NgxCountrySelector` and `MatCountrySelector`: public api (breaking), demo, example, tests, readme.
- Code-units `NgxCultureSelector` and `MatCultureSelector`: no code-change.
- Applications which use a country-selector without passing `countries` have to pass `allCountries` (or an own list) after updating.

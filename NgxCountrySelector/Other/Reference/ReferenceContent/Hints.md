# Hints

## Requirements

The following tools from the [tools-list](https://github.com/anionDev/ScriptCollection/blob/main/ScriptCollection/Other/Reference/ReferenceContent/Articles/RequirementsForCommonProjectStructure.md#Tools) are required to build this code-unit:

- `cyclonedx-npm`
- `docfx`
- `git`
- `gitversion`
- `ng`
- `npm`
- `python`
- `reportgenerator`
- `scriptcollection`

## IDE

The recommended IDE for this codeunit is [Visual Studio Code](https://code.visualstudio.com/).

## What this codeunit contains

The codeunit consists of one part only: `NgxCountrySelectorComponent`, the control which lets the user choose one country from a list of countries which the application passes in.

It is exported by `src/public-api.ts`, which is the entry-file of the package, together with the `NgxCountry` interface which describes one entry of that list.

## How the component works

- `countries` is the required list of `NgxCountry`s (`{ code, name }`) the user can choose from, in the order they are offered. The component does not validate or normalize the entries: whatever is passed in (for example `{ code: 'AT', name: 'Austria' }`) is shown and emitted as-is. An application which wants to offer every country passes `allCountries`.
- `selectedCountry` optionally preselects one of the countries by its `code`.
- Every country is shown as its flag and its name (`labelOf`); the flag is derived from the `code` (`flagOf`) and is not shipped as a picture.
- The component is a thin wrapper around `mat-select`: the trigger showing the label of the currently chosen entry, and the dropdown listing the labels of all entries, are `mat-select`'s own native behavior - the component does not implement any of that itself.
- `countrySelected` emits the `code` of the entry the user chose (not the name). The component does not apply the chosen country anywhere by itself: what the chosen country means (for example a nationality or a shipping-destination) is the decision of the application.

Consequences for a change of this codeunit:

- Do not let the component apply the country anywhere itself. Keep it a pure "list in, choice out" control.
- Do not hard-code a list of countries inside the component. The caller decides which countries are offered and which name is shown for them (for example a translated country-name instead of an English one).

## Usage

The usage of the package is documented in the `ReadMe.md` of this codeunit.

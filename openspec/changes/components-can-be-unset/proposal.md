## Why

An application which treats the settings of its users as optional has to show that a user did not choose a value.
The country-selectors and the culture-selectors already show nothing as chosen when they get no selected value, but no testcase stated that for a value which is removed afterwards.
The darkmode-toggle-button had no such state at all: its mode was always one of `system`, `light` and `dark`, so an application could not show that the user did not choose a color-scheme.

## What Changes

- **BREAKING** `NgxDarkmodeService.mode` is a `WritableSignal<ThemeMode | null>`: `null` states that no mode is
  chosen. The document then follows the operating-system, nothing is stored and the control marks no button.
- **BREAKING** `MatDarkmodeController` is a `ValueListenable<ThemeMode?>` and `setMode` accepts `null` with the same
  meaning; `ThemeModeStore.save` gets `null` passed in that case. The `builder` of `MatDarkmodeScope` still gets a
  `ThemeMode` (`ThemeMode.system` while no mode is chosen).
- The default stays unchanged in both packages: a user who did not choose anything yet gets the mode `system`. The
  state "no mode is chosen" is only reached from code.
- Testcases state for all four selector-code-units that a preselected value which is removed afterwards results in
  nothing being shown as chosen.

## Capabilities

### New Capabilities

### Modified Capabilities

- `ui-components`: every component can be set to no chosen value from code

## Impact

- `NgxDarkmodeToggleButton`, `MatDarkmodeToggleButton`: source-code, testcases, ReadMe
- `NgxCountrySelector`, `NgxCultureSelector`, `MatCountrySelector`, `MatCultureSelector`: testcases only
- Applications which read the mode have to handle `null`; own implementations of `ThemeModeStore` have to accept
  `null` in `save`

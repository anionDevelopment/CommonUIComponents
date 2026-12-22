## 1. Darkmode-toggle-button

- [x] 1.1 `NgxDarkmodeService.mode` accepts `null`: the attribute `data-theme` and the stored entry are removed
- [x] 1.2 `NgxDarkmodeToggleButtonComponent` marks no button while no mode is chosen
- [x] 1.3 `MatDarkmodeController.setMode` accepts `null`; both implementations of `ThemeModeStore` keep nothing then
- [x] 1.4 `MatDarkmodeScope` passes `ThemeMode.system` to its builder while no mode is chosen
- [x] 1.5 `MatDarkmodeToggleButton` marks no button while no mode is chosen and ignores a tap on the marked button
- [x] 1.6 Testcases for both code-units

## 2. Selectors

- [x] 2.1 Testcases for `NgxCountrySelector`, `NgxCultureSelector`, `MatCountrySelector` and `MatCultureSelector`
  which remove a preselected value afterwards

## 3. Documentation

- [x] 3.1 Update the ReadMe of both darkmode-code-units
- [x] 3.2 Update the changelog

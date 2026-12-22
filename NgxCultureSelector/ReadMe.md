# NgxCultureSelector

## Purpose

`ngx-culture-selector` is an angular-component which lets the user choose a culture (for example `en-GB`, `de`, `de-AT` or `fr`) from a configurable list of cultures.

## Idea

Applications which are available in several languages or regional variants usually need one control which lets the user switch between them.
Which cultures are offered - and which text is shown for each of them - differs per application, so the component does not hard-code either: it takes the list as input and only reports which culture the user chose.
Applying the chosen culture (for example switching the locale of the application) is deliberately left to the application which uses the component.
For an application which simply wants to offer every culture, the package ships such a list as `allCultures`, which the application passes explicitly: every language of the country-information of the repository on its own (for example `de`, `German`) and every common combination of a language and a country (for example `de-AT`, `German (Austria)`).
`allCultures` is generated from `Other/Resources/CountryInformation` (`Languages.csv`, `CommonForeignLanguagesInCountries.csv` and `Countries.csv`, taken from the repository CountryInformation), which is the single source of truth for it.

## Example

![The component closed, showing the currently chosen culture](Other/Reference/Technical/Images/CultureSelectorClosed.png)
![The component with its dropdown open, listing the four cultures of the example below](Other/Reference/Technical/Images/CultureSelectorOpen.png)

The trigger always shows the label of the currently chosen culture.
Clicking it opens a dropdown which lists the label of every culture that was passed in - this is the native behavior of the underlying `mat-select` and needs no further code.

## Requirements

- Angular 22
- `@angular/localize` 22, loaded by the application (see [Translations](#translations))
- Angular Material 22 (the component is built on `mat-select`)

## Installation

The package is published at [npmjs.com/package/@aniondev/ngx-culture-selector](https://www.npmjs.com/package/@aniondev/ngx-culture-selector).

```text
npm install @aniondev/ngx-culture-selector
```

## Usage

### 1. Include the theme once

The component is built on Angular Material, so the application has to include a Material-3-theme exactly once in its `styles.scss`:

```scss
@use '@angular/material' as mat;

html {
  color-scheme: light dark;
  @include mat.theme((color: mat.$azure-palette, typography: Roboto, density: 0));
}
```

### 2. Use the component

The component is standalone, so it is imported directly by the component which shows it.
Its trigger always shows the label of the currently chosen culture; clicking it opens a dropdown with the label of every culture that was passed in:

```typescript
import { Component } from '@angular/core';
import { NgxCultureOption, NgxCultureSelectorComponent } from '@aniondev/ngx-culture-selector';

@Component({
  selector: 'app-toolbar',
  imports: [NgxCultureSelectorComponent],
  template: `<ngx-culture-selector [cultures]="cultures" (cultureSelected)="onCultureSelected($event)" />`,
})
export class ToolbarComponent {
  protected readonly cultures: NgxCultureOption[] = [
    { culture: 'en-GB', label: 'English (UK)' },
    { culture: 'de', label: 'German' },
    { culture: 'de-AT', label: 'German (Austria)' },
    { culture: 'fr', label: 'French' },
  ];

  protected onCultureSelected(culture: string): void {
    // for example: switch the locale of the application
  }
}
```

### 3. Inputs and outputs

| Name              | Type                            | Default     | Description                                                                                                                                                                                                            |
| ----------------- | ------------------------------- | ----------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `cultures`        | `readonly NgxCultureOption[]`   | (required)  | The cultures the user can choose from. Each entry has a `culture` (the identifier, for example `'en-GB'`) and a `label` (the text shown for it, typically the language-name in English, for example `'English (UK)'`). |
| `selectedCulture` | `string \| undefined`           | `undefined` | The `culture` of the entry which is preselected.                                                                                                                                                                       |
| `label`           | `string`                        | `'Culture'` | The label of the control itself. Its default-text is translated by `$localize` (see [Translations](#translations)).                                                                                                    |
| `cultureSelected` | `EventEmitter<string>` (output) | -           | Emits the `culture` of the entry the user chose.                                                                                                                                                                       |

Both which cultures are offered and which text is shown for each of them are decided entirely by the caller - the component itself does not hard-code any real-world culture; `allCultures` is only data which the caller can pass.
It also does not apply the chosen culture anywhere itself (for example to `document`, to a translation-service or to the `localStorage`): which mechanism an application uses to switch its locale is its own decision.

## Translations

The default-texts of the component (the label "Culture") are marked with `$localize`, so the application which uses the component has to load `@angular/localize/init` (for example as a polyfill) and translate them like its own texts.
A text which the application passes to the component itself is shown as it is.

The texts of the component are extracted into `Other/Resources/Translations` (`npm run extract-translations`), and `Other/CommonTasks.py` creates and synchronizes the translation-files for every culture of the list which ScriptCollection's `GeneralUtilities.get_common_supported_ui_languages_for_angular(True)` defines.
The xlf-files are not edited by hand.

## Development

This repository implements the common project structure.
The whole pipeline (build, linting, testcases) runs with:

```text
task bb
```

The repository contains a small demo-application which shows the component (it is not part of the published package).
It is started with `task rdngxculture` and it is also what the visual-regression-tests take their screenshots of.
After an intended change of the appearance the baseline-screenshots are regenerated with `task uvrb`.

## Further information

- The reference of this codeunit is documented in [index.md](./Other/Reference/ReferenceContent/index.md).
- Which requirements have to be fulfilled to run the scripts of this codeunit is documented in [Hints.md](./Other/Reference/ReferenceContent/Hints.md).
- How this codeunit is built is documented in [HowToBuild.md](./Other/Reference/ReferenceContent/HowToBuild.md).

## License

See `License.txt`.

# NgxDarkmodeToggleButton

## Purpose

`ngx-darkmode-toggle-button` is an angular-component which lets the user choose the color-scheme of a web-application between the three modes `system`, `light` and `dark`.
The choice is kept over reloads and sessions.

## Idea

Apps, websites and web-applications usually have a light- and a dark-appearance, and the operating-systems have that setting as well.
Most users want the application to simply follow their operating-system, but they also want to be able to override that for one application.

A two-state toggle cannot express that: it only knows "light" and "dark" and therefore loses exactly the mode which most users want.
This component therefore offers all three modes at the same time, each of them reachable with one click.

## Example

![The component in the mode light](Other/Reference/Technical/Images/ThemeSwitcherLight.png)
![The component in the mode dark](Other/Reference/Technical/Images/ThemeSwitcherDark.png)

The three modes are visible at the same time and the active one is highlighted.
In the mode `dark` the same page is dark and the third button is the highlighted one.

## Requirements

- Angular 22
- `@angular/localize` 22, loaded by the application (see [Translations](#translations))
- Angular Material 22 (the component uses the Material-3-theming-API and the system-tokens `--mat-sys-*`)
- An icon-font which is provided by the application, see step 3 of the usage. This package deliberately does not bring one: which icon-font an application uses is its own decision, and a second one would only add weight.

## Installation

The package is published at [npmjs.com/package/@aniondev/ngx-darkmode-toggle-button](https://www.npmjs.com/package/@aniondev/ngx-darkmode-toggle-button).

```text
npm install @aniondev/ngx-darkmode-toggle-button
```

## Usage

### 1. Include the theme once

The component does not bring its own theme and does not exchange stylesheets at runtime.
It only switches the css-property `color-scheme`, which Material-3 evaluates by itself.
Include `mat.theme()` exactly once in your `styles.scss`:

```scss
@use '@angular/material' as mat;

html {
  color-scheme: light dark;              // this is the mode "system"
  @include mat.theme((color: mat.$azure-palette, typography: Roboto, density: 0));

  &[data-theme='light'] { color-scheme: light; }
  &[data-theme='dark']  { color-scheme: dark; }
}

body {
  background: var(--mat-sys-background);
  color: var(--mat-sys-on-background);
}
```

The application's own components must take their colors from the system-tokens (`var(--mat-sys-on-surface)` and so on).
A hard-coded color stays as it is when the scheme changes.

### 2. Set the attribute before the first frame

Without this the page is drawn in the wrong scheme for a moment after a reload.
Put this blocking script into the `<head>` of your `index.html`, before all stylesheets:

```html
<script>
  var t = localStorage.getItem('theme');
  if (t && t !== 'system') document.documentElement.setAttribute('data-theme', t);
</script>
```

The duplication of that logic is intended: the attribute has to be set before the application is bootstrapped.

### 3. Provide an icon-font

The component shows its three modes as icons of the font `Material Icons` (`light_mode`, `computer` and `dark_mode`).
The font is provided by the application, not by this package.

If the font is loaded from a font-provider then its stylesheet usually already assigns the font to the elements.
If it is delivered with the application (which makes the appearance independent of an external service) then the assignment has to be made once, because the font-package only contains the font itself:

```scss
mat-icon {
  font-family: 'Material Icons';
  font-size: 24px;
  line-height: 1;
  font-feature-settings: 'liga';
}
```

Without this an icon is displayed as the text of its name instead of as a symbol.

### 4. Use the component

The component is standalone, so it is imported directly by the component which shows it:

```typescript
import { Component } from '@angular/core';
import { NgxDarkmodeToggleButtonComponent } from '@aniondev/ngx-darkmode-toggle-button';

@Component({
  selector: 'app-toolbar',
  imports: [NgxDarkmodeToggleButtonComponent],
  template: `<ngx-darkmode-toggle-button />`,
})
export class ToolbarComponent { }
```

Every label which is not set shows its default-text, which is translated by `$localize` (see [Translations](#translations)).
The labels can be replaced by other texts:

```html
<ngx-darkmode-toggle-button
  aria-label="Farbschema"
  lightLabel="Hell"
  systemLabel="System"
  darkLabel="Dunkel" />
```

### 5. Read or set the mode from code

The chosen mode is available as a signal, so it can be read and written from anywhere - for example to store it in the profile of the user:

```typescript
import { Component, effect, inject } from '@angular/core';
import { NgxDarkmodeService, ThemeMode } from '@aniondev/ngx-darkmode-toggle-button';

@Component({ /* ... */ })
export class SettingsComponent {

  private readonly darkmodeService = inject(NgxDarkmodeService);

  public constructor() {
    effect(() => {
      const mode: ThemeMode | null = this.darkmodeService.mode();
      // for example: send the mode to the backend of your application
    });
  }

  public applyModeOfUserProfile(mode: ThemeMode | null): void {
    this.darkmodeService.mode.set(mode);
  }
}
```

The mode can also be set to `null`, which states that no mode is chosen.
This is meant for an application which manages the choice itself (for example in the profile of the user) and wants to show that the user did not choose anything: the document then follows the operating-system like in the mode `system`, but the control marks none of its buttons.

## Behavior

| Mode                       | Attribute `data-theme` | `color-scheme` | Result                                                                 |
| -------------------------- | ---------------------- | -------------- | ---------------------------------------------------------------------- |
| `system`                   | not set                | `light dark`   | follows the operating-system-theme                                     |
| `light`                    | `light`                | `light`        | always light, the operating-system is ignored                          |
| `dark`                     | `dark`                 | `dark`         | always dark, the operating-system is ignored                           |
| `null` (no mode is chosen) | not set                | `light dark`   | follows the operating-system-theme, no button of the control is marked |

The mode is stored in the `localStorage` under the key `theme`.
A missing or an invalid value is treated as `system`, which is also the default for a user who did not choose anything yet.
While no mode is chosen (`null`) nothing is stored; that state is only reached by setting it from code and therefore has to be set again by the application after a reload of the page.

With server-side-rendering or prerendering neither `localStorage` nor `window` is touched while the service is constructed: the stored value is read in `afterNextRender`.

## Translations

The default-texts of the component ("Color scheme", "Light", "System" and "Dark") are marked with `$localize`, so the application which uses the component has to load `@angular/localize/init` (for example as a polyfill) and translate them like its own texts.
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
It is started with `task rdngxdarkmode` and it is also what the visual-regression-tests take their screenshots of.
After an intended change of the appearance the baseline-screenshots are regenerated with `task uvrb`.

## Further information

- The reference of this codeunit is documented in [index.md](./Other/Reference/ReferenceContent/index.md).
- Which requirements have to be fulfilled to run the scripts of this codeunit is documented in [Hints.md](./Other/Reference/ReferenceContent/Hints.md).
- How this codeunit is built is documented in [HowToBuild.md](./Other/Reference/ReferenceContent/HowToBuild.md).

## License

See `License.txt`.

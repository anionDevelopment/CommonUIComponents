## Why

Like `allCountries` for the country-selectors, an application which simply wants to offer every culture needs a ready list instead of writing one itself. The data for it is already part of the repository (`Other/Resources/CountryInformation`).

## What Changes

- `NgxCultureSelector` exports `allCultures: readonly NgxCultureOption[]`, `MatCultureSelector` exports `allCultures: List<MatCultureOption>`.
- `allCultures` contains every language of `Languages.csv` on its own (for example `de`, "German") and every combination of `CommonForeignLanguagesInCountries.csv` (for example `ar-DZ`, "Arabic (Algeria)"; `es-AR`, "Spanish (Argentina)"), ordered by label. The identifiers follow BCP 47 (`<language>-<country>`).
- `<codeunit>/Other/UpdateDependencies.py` of both culture-selectors regenerates `allCultures` and fails on inconsistent data.
- The culture-list-argument stays required: `allCultures` is passed explicitly, there is no default.
- `NgxCultureOption` moves into its own file `ngx-culture-option.ts` (still exported by the package), and the input `cultures` accepts `readonly NgxCultureOption[]`.
- Workaround: `Languages.csv` contains the two-letter-codes "de" and "fa" more than once (Austro-Bavarian German, Swiss German, Dari). Until the generation of that file in the repository CountryInformation is fixed, these three entries are removed from the local copy.

## Capabilities

### New Capabilities

- `all-cultures`: Source and regeneration of the list of every culture.

### Modified Capabilities

- `selector-entries`: The culture-selector-requirement gains the scenario "All cultures are wanted".

## Impact

- `NgxCultureSelector`, `MatCultureSelector`: `UpdateDependencies.py`, new generated file, public api (additive), tests, readmes.
- `Other/Resources/CountryInformation/Languages.csv`: workaround, overwritten by the next update of the dependencies.

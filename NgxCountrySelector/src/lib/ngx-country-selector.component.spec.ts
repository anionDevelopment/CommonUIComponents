import { ComponentFixture, TestBed } from '@angular/core/testing';
import { HarnessLoader } from '@angular/cdk/testing';
import { TestbedHarnessEnvironment } from '@angular/cdk/testing/testbed';
import { MatSelectHarness } from '@angular/material/select/testing';
import { NoopAnimationsModule } from '@angular/platform-browser/animations';
import { allCountries } from './all-countries';
import { NgxCountry, flagOf, labelOf } from './ngx-country';
import { NgxCountrySelectorComponent } from './ngx-country-selector.component';

/**
 * Compares two texts the way the generated lists are ordered: a letter with a diacritic counts as its base letter
 * and upper and lower case are not distinguished; texts which are equal by this are compared by their original text.
 */
function compareForSorting(first: string, second: string): number {
  const fold = (text: string): string => text.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase();
  const foldedFirst: string = fold(first);
  const foldedSecond: string = fold(second);
  if (foldedFirst !== foldedSecond) {
    return foldedFirst < foldedSecond ? -1 : 1;
  }
  if (first === second) {
    return 0;
  }
  return first < second ? -1 : 1;
}

describe('flagOf', () => {

  it('derives the flag of a country from its code', () => {
    // Two regional-indicator-letters: "D" and "E" for germany.
    expect(flagOf('DE')).toBe('\u{1f1e9}\u{1f1ea}');
    expect(flagOf('JP')).toBe('\u{1f1ef}\u{1f1f5}');
  });

  it('derives the flag from a lower-case code as well', () => {
    expect(flagOf('de')).toBe(flagOf('DE'));
  });

  it('has no flag for something which is not a two-letter-code', () => {
    expect(flagOf('GER')).toBe('');
    expect(flagOf('1!')).toBe('');
  });

  it('shows a country as its flag and its english name', () => {
    expect(labelOf({ code: 'DE', name: 'Germany' })).toBe('\u{1f1e9}\u{1f1ea} Germany');
  });
});

describe('allCountries', () => {

  it('holds the countries of the countries-file of the repository', () => {
    expect(allCountries).toContainEqual({ code: 'DE', name: 'Germany' });
    expect(allCountries).toContainEqual({ code: 'JP', name: 'Japan' });
  });

  it('gives every country its own code', () => {
    const codes = new Set<string>(allCountries.map((country) => country.code));

    expect(codes.size).toBe(allCountries.length);
  });

  it('states every code as two upper-case letters', () => {
    for (const country of allCountries) {
      expect(country.code).toMatch(/^[A-Z]{2}$/);
    }
  });

  it('is ordered by the english name, which is how it is read', () => {
    const names: string[] = allCountries.map((country) => country.name);

    expect(names).toEqual([...names].sort(compareForSorting));
  });
});

describe('NgxCountrySelectorComponent', () => {

  const countries: NgxCountry[] = [
    { code: 'DE', name: 'Germany' },
    { code: 'FR', name: 'France' },
    { code: 'JP', name: 'Japan' },
  ];

  let fixture: ComponentFixture<NgxCountrySelectorComponent>;
  let loader: HarnessLoader;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [NgxCountrySelectorComponent, NoopAnimationsModule],
    }).compileComponents();
    fixture = TestBed.createComponent(NgxCountrySelectorComponent);
    fixture.componentRef.setInput('countries', countries);
    fixture.detectChanges();
    loader = TestbedHarnessEnvironment.loader(fixture);
  });

  it('lists every provided country with its flag and its name', async () => {
    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    await select.open();

    const options = await select.getOptions();
    const labels: string[] = await Promise.all(options.map((option) => option.getText()));
    expect(labels).toEqual(countries.map((country) => labelOf(country)));
  });

  it('offers exactly the countries of another list when it is given another one', async () => {
    const otherCountries: NgxCountry[] = [
      { code: 'CH', name: 'Switzerland' },
      { code: 'AT', name: 'Austria' },
    ];
    fixture.componentRef.setInput('countries', otherCountries);
    fixture.detectChanges();
    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    await select.open();

    const options = await select.getOptions();
    const labels: string[] = await Promise.all(options.map((option) => option.getText()));
    expect(labels).toEqual(otherCountries.map((country) => labelOf(country)));
  });

  it('offers all countries of the world only when it is given allCountries', async () => {
    fixture.componentRef.setInput('countries', allCountries);
    fixture.detectChanges();
    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    await select.open();

    expect((await select.getOptions()).length).toBe(allCountries.length);
  });

  it('shows the preselected country in the trigger', async () => {
    fixture.componentRef.setInput('selectedCountry', 'JP');
    fixture.detectChanges();

    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    expect(await select.getValueText()).toBe(labelOf({ code: 'JP', name: 'Japan' }));
  });

  it('shows no country as chosen when the preselected country is removed afterwards', async () => {
    fixture.componentRef.setInput('selectedCountry', 'JP');
    fixture.detectChanges();

    fixture.componentRef.setInput('selectedCountry', undefined);
    fixture.detectChanges();

    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    expect(await select.isEmpty()).toBe(true);
  });

  it('shows the label it was given', async () => {
    fixture.componentRef.setInput('label', 'Nationality');
    fixture.detectChanges();

    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    expect(await select.getValueText()).toBeDefined();
    expect(fixture.nativeElement.textContent as string).toContain('Nationality');
  });

  it('emits the code of the country the user chose, not its name', async () => {
    const chosenCountries: string[] = [];
    fixture.componentInstance.countrySelected.subscribe((country: string) => chosenCountries.push(country));

    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    await select.clickOptions({ text: labelOf({ code: 'FR', name: 'France' }) });

    expect(chosenCountries).toEqual(['FR']);
  });
});

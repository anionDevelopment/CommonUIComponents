import { ComponentFixture, TestBed } from '@angular/core/testing';
import { HarnessLoader } from '@angular/cdk/testing';
import { TestbedHarnessEnvironment } from '@angular/cdk/testing/testbed';
import { MatSelectHarness } from '@angular/material/select/testing';
import { NoopAnimationsModule } from '@angular/platform-browser/animations';
import { allCultures } from './all-cultures';
import { NgxCultureOption } from './ngx-culture-option';
import { NgxCultureSelectorComponent } from './ngx-culture-selector.component';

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

describe('allCultures', () => {

  it('holds every language on its own', () => {
    expect(allCultures).toContainEqual({ culture: 'de', label: 'German' });
    expect(allCultures).toContainEqual({ culture: 'en', label: 'English' });
    expect(allCultures).toContainEqual({ culture: 'ar', label: 'Arabic' });
  });

  it('holds the common combinations of a language and a country', () => {
    expect(allCultures).toContainEqual({ culture: 'ar-DZ', label: 'Arabic (Algeria)' });
    expect(allCultures).toContainEqual({ culture: 'es-AR', label: 'Spanish (Argentina)' });
    expect(allCultures).toContainEqual({ culture: 'de-AT', label: 'German (Austria)' });
  });

  it('gives every culture its own identifier', () => {
    const identifiers = new Set<string>(allCultures.map((option) => option.culture));

    expect(identifiers.size).toBe(allCultures.length);
  });

  it('is ordered by the label, which is how it is read', () => {
    const labels: string[] = allCultures.map((option) => option.label);

    expect(labels).toEqual([...labels].sort(compareForSorting));
  });
});

describe('NgxCultureSelectorComponent', () => {

  const cultures: NgxCultureOption[] = [
    { culture: 'en-GB', label: 'English (UK)' },
    { culture: 'de', label: 'German' },
    { culture: 'de-AT', label: 'German (Austria)' },
    { culture: 'fr', label: 'French' },
  ];

  let fixture: ComponentFixture<NgxCultureSelectorComponent>;
  let loader: HarnessLoader;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [NgxCultureSelectorComponent, NoopAnimationsModule],
    }).compileComponents();
    fixture = TestBed.createComponent(NgxCultureSelectorComponent);
    fixture.componentRef.setInput('cultures', cultures);
    fixture.detectChanges();
    loader = TestbedHarnessEnvironment.loader(fixture);
  });

  it('lists the label of every provided culture as an option', async () => {
    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    await select.open();

    const options = await select.getOptions();
    const labels: string[] = await Promise.all(options.map((option) => option.getText()));
    expect(labels).toEqual(cultures.map((culture) => culture.label));
  });

  it('offers exactly allCultures when it is given allCultures', async () => {
    fixture.componentRef.setInput('cultures', allCultures);
    fixture.detectChanges();
    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    await select.open();

    const options = await select.getOptions();
    const labels: string[] = await Promise.all(options.map((option) => option.getText()));
    expect(labels).toEqual(allCultures.map((culture) => culture.label));
  });

  it('shows the label of the preselected culture in the trigger', async () => {
    fixture.componentRef.setInput('selectedCulture', 'de-AT');
    fixture.detectChanges();

    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    expect(await select.getValueText()).toBe('German (Austria)');
  });

  it('shows no culture as chosen when the preselected culture is removed afterwards', async () => {
    fixture.componentRef.setInput('selectedCulture', 'de-AT');
    fixture.detectChanges();

    fixture.componentRef.setInput('selectedCulture', undefined);
    fixture.detectChanges();

    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    expect(await select.isEmpty()).toBe(true);
  });

  it('emits the culture-identifier of the culture the user chose', async () => {
    const chosenCultures: string[] = [];
    fixture.componentInstance.cultureSelected.subscribe((culture: string) => chosenCultures.push(culture));

    const select: MatSelectHarness = await loader.getHarness(MatSelectHarness);
    await select.clickOptions({ text: 'German (Austria)' });

    expect(chosenCultures).toEqual(['de-AT']);
  });
});

import { ChangeDetectionStrategy, Component, input, output } from '@angular/core';
import { MatFormFieldModule } from '@angular/material/form-field';
import { MatSelectChange, MatSelectModule } from '@angular/material/select';
import { NgxCountry, labelOf } from './ngx-country';

/**
 * Lets the user choose one country, shown with its flag and its English name.
 *
 * The component offers exactly the countries it is given through `countries` - none more, none less, in the given
 * order - because which countries are allowed is a decision of the application. An application which wants to
 * offer every country passes `allCountries`, the list of every country, explicitly. What the chosen country *means* - a
 * nationality, a place of residence, a shipping-destination - is the application's business; the component emits
 * the code of the country and does nothing else with it.
 *
 * A country is found by typing its name: `mat-select` jumps to the option whose text starts with the letters
 * which are typed while the list is open, which is what keeps a list of almost 200 entries usable without a
 * search-field of its own.
 */
@Component({
  selector: 'ngx-country-selector',
  standalone: true,
  imports: [MatFormFieldModule, MatSelectModule],
  changeDetection: ChangeDetectionStrategy.OnPush,
  templateUrl: './ngx-country-selector.component.html',
  styleUrl: './ngx-country-selector.component.scss',
})
export class NgxCountrySelectorComponent {

  /** The countries the user can choose from, in the order they are offered. Their `code`-values have to be distinct. */
  public readonly countries = input.required<readonly NgxCountry[]>();

  /** The code of the country which is preselected. */
  public readonly selectedCountry = input<string | undefined>(undefined);

  /** The label of the control itself. Its default-text is translated by `$localize` (id "NgxCountrySelector.label"). */
  public readonly label = input<string>($localize`:@@NgxCountrySelector.label:Country`);

  /** Emits the code of the country the user chose, for example "DE". */
  public readonly countrySelected = output<string>();

  /** What is shown for one country: its flag and its English name. */
  protected labelOf(country: NgxCountry): string {
    return labelOf(country);
  }

  protected onSelectionChange(change: MatSelectChange): void {
    this.countrySelected.emit(change.value as string);
  }
}

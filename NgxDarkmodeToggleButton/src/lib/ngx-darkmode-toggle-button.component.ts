import { ChangeDetectionStrategy, Component, inject, input } from '@angular/core';
import { MatButtonToggleChange, MatButtonToggleModule } from '@angular/material/button-toggle';
import { MatIconModule } from '@angular/material/icon';
import { NgxDarkmodeService, ThemeMode } from './ngx-darkmode.service';

/**
 * Lets the user choose between the three modes "light", "system" and "dark".
 *
 * All three modes are visible at the same time and every one of them is reachable with one click. A two-state
 * toggle is deliberately not used: it can not express "system", which is the mode most users want, because it
 * follows the setting of their operating-system.
 *
 * While no mode is chosen (see "mode" of the NgxDarkmodeService) none of the three buttons is marked.
 */
@Component({
  selector: 'ngx-darkmode-toggle-button',
  standalone: true,
  imports: [MatButtonToggleModule, MatIconModule],
  changeDetection: ChangeDetectionStrategy.OnPush,
  templateUrl: './ngx-darkmode-toggle-button.component.html',
  styleUrl: './ngx-darkmode-toggle-button.component.scss',
})
export class NgxDarkmodeToggleButtonComponent {

  protected readonly service = inject(NgxDarkmodeService);

  /** The label of the whole control. Its default-text is translated by `$localize` (id "NgxDarkmodeToggleButton.ariaLabel"). */
  public readonly ariaLabel = input<string>($localize`:@@NgxDarkmodeToggleButton.ariaLabel:Color scheme`, { alias: 'aria-label' });

  /** The label of the button for the light-mode. Its default-text is translated by `$localize` (id "NgxDarkmodeToggleButton.lightLabel"). */
  public readonly lightLabel = input<string>($localize`:@@NgxDarkmodeToggleButton.lightLabel:Light`);

  /** The label of the button which follows the operating-system. Its default-text is translated by `$localize` (id "NgxDarkmodeToggleButton.systemLabel"). */
  public readonly systemLabel = input<string>($localize`:@@NgxDarkmodeToggleButton.systemLabel:System`);

  /** The label of the button for the dark-mode. Its default-text is translated by `$localize` (id "NgxDarkmodeToggleButton.darkLabel"). */
  public readonly darkLabel = input<string>($localize`:@@NgxDarkmodeToggleButton.darkLabel:Dark`);

  protected onModeChanged(change: MatButtonToggleChange): void {
    this.service.mode.set(change.value as ThemeMode);
  }
}

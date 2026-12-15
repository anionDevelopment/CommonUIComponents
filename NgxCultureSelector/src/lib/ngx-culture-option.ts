/**
 * One culture the user can choose, together with the text which is shown for it.
 */
export interface NgxCultureOption {

  /** The culture-identifier, for example "en-GB", "de" or "de-AT". This is the value which `cultureSelected` emits. */
  culture: string;

  /** The text shown for this entry, typically the name of the language in English, for example "English (UK)". */
  label: string;
}

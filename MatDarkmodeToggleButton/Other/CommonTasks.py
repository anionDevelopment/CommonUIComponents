from ScriptCollection.GeneralUtilities import GeneralUtilities
from ScriptCollection.TFCPS.Flutter.TFCPS_CodeUnitSpecific_Flutter import TFCPS_CodeUnitSpecific_Flutter_Functions,TFCPS_CodeUnitSpecific_Flutter_CLI


def common_tasks():
    tf:TFCPS_CodeUnitSpecific_Flutter_Functions=TFCPS_CodeUnitSpecific_Flutter_CLI.parse(__file__)
    tf.do_common_tasks(tf.get_version_of_project(),"mat_darkmode_toggle_button")#codeunit-version should always be the same as project-version
    #app_en.arb is the source of truth for which texts exist; this synchronizes the other arb-files with the xlf-files in Other/Resources/Translations.
    tf.organize_translations("mat_darkmode_toggle_button/lib/l10n",GeneralUtilities.get_common_supported_ui_languages_for_flutter(True))


if __name__ == "__main__":
    common_tasks()

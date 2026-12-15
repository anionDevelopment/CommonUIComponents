from ScriptCollection.GeneralUtilities import GeneralUtilities
from ScriptCollection.TFCPS.NodeJS.TFCPS_CodeUnitSpecific_NodeJS import TFCPS_CodeUnitSpecific_NodeJS_Functions,TFCPS_CodeUnitSpecific_NodeJS_CLI


def common_tasks():
    tf:TFCPS_CodeUnitSpecific_NodeJS_Functions=TFCPS_CodeUnitSpecific_NodeJS_CLI.parse(__file__)
    tf.do_common_tasks(tf.get_version_of_project())#codeunit-version should always be the same as project-version
    tf.organize_translations(GeneralUtilities.get_common_supported_ui_languages_for_angular(True))#extracts the in-app texts into "Other/Resources/Translations/messages.xlf" ("npm run extract-translations") and synchronizes the files of the cultures with it


if __name__ == "__main__":
    common_tasks()

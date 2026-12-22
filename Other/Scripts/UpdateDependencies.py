import os
from ScriptCollection.TFCPS.TFCPS_Generic import TFCPS_Generic_CLI, TFCPS_Generic_Functions


# The data about countries and languages is maintained in the repository "CountryInformation", so this repository
# only keeps a copy of it, which is refreshed when the dependencies are updated (and never while building, because a
# build is not allowed to change tracked files).
country_information_source_folder: str = "https://raw.githubusercontent.com/anionDevelopment/CountryInformation/refs/heads/main/CountryInformation/Other/Resources/Data"

country_information_files: list[str] = [
    "Countries.csv",
    "CommonForeignLanguagesInCountries.csv",
    "Languages.csv",
]


def update_country_information(t: TFCPS_Generic_Functions) -> None:
    target_folder: str = os.path.join(t.repository_folder, "Other", "Resources", "CountryInformation")
    for file_name in country_information_files:
        t.tfcps_Tools_General.download_file(f"{country_information_source_folder}/{file_name}", os.path.join(target_folder, file_name))


def update_dependencies() -> None:
    t: TFCPS_Generic_Functions = TFCPS_Generic_CLI().parse(__file__)
    update_country_information(t)


if __name__ == "__main__":
    update_dependencies()

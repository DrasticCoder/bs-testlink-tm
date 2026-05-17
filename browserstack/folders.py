import json

from utils.logger import (
    get_logger,
    milestone
)

from browserstack.mapping import (
    MappingManager
)

logger = get_logger(__name__)


class BrowserStackFolderImporter:

    ROOT_FOLDER_NAME = (
        "TestLink Migrated"
    )

    def __init__(
        self,
        client,
        input_file,
        project_mapping_file
    ):

        self.client = client

        self.input_file = input_file

        self.project_mapping = (
            self._load_mapping(
                project_mapping_file
            )
        )

        self.mapping = MappingManager()

    # =====================================================
    # MAIN
    # =====================================================

    def import_folders(self):

        milestone(
            logger,
            "Importing Folders"
        )

        # ==========================================
        # USE FIRST PROJECT
        # ==========================================

        if not self.project_mapping:

            raise Exception(
                "No BrowserStack projects found"
            )

        bs_project_id = next(
            iter(self.project_mapping.values())
        )

        # ==========================================
        # CREATE ROOT FOLDER
        # ==========================================

        root_folder_id = (
            self._get_or_create_root_folder(
                bs_project_id
            )
        )

        imported = 0

        with open(
            self.input_file,
            "r"
        ) as f:

            for line in f:

                suite = json.loads(line)

                # ==================================
                # MAP EVERYTHING
                # TO ROOT FOLDER
                # ==================================

                self.mapping.add(
                    "folders",
                    suite["id"],
                    root_folder_id
                )

                imported += 1

        logger.info(
            f"Mapped {imported} suites "
            f"to root folder"
        )

    # =====================================================
    # ROOT FOLDER
    # =====================================================

    def _get_or_create_root_folder(
        self,
        bs_project_id
    ):

        endpoint = (
            f"projects/"
            f"{bs_project_id}/folders"
        )

        payload = {
            "folder": {
                "name":
                    self.ROOT_FOLDER_NAME,

                "description":
                    "Migrated from TestLink"
            }
        }

        try:

            response = self.client.post(
                endpoint,
                payload,
                ignore_conflict=True
            )

            logger.info(response)

            folder = response.get(
                "folder",
                {}
            )

            # ======================================
            # IMPORTANT
            # BrowserStack returns id
            # NOT identifier
            # ======================================

            folder_id = folder.get("id")

            if folder_id:

                return folder_id

        except Exception as e:

            logger.warning(str(e))

        # ==========================================
        # FALLBACK
        # ==========================================

        folders = self.client.get(endpoint)

        for folder in folders.get(
            "folders",
            []
        ):

            if (
                folder.get("name")
                ==
                self.ROOT_FOLDER_NAME
            ):

                return folder.get("id")

        raise Exception(
            "Failed creating root folder"
        )

    # =====================================================
    # HELPERS
    # =====================================================

    def _load_mapping(
        self,
        path
    ):

        with open(path, "r") as f:

            return json.load(f)

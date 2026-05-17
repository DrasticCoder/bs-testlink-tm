import json
from pathlib import Path

from utils.logger import (
    get_logger,
    milestone
)

from browserstack.mapping import (
    MappingManager
)

logger = get_logger(__name__)


class BrowserStackAttachmentImporter:

    def __init__(
        self,
        client,
        manifest_file,
        attachment_root
    ):

        self.client = client

        self.manifest_file = manifest_file

        self.attachment_root = Path(
            attachment_root
        )

        self.mapping = MappingManager()

    def import_attachments(self):

        milestone(
            logger,
            "Importing Attachments"
        )

        testcase_mapping = (
            self.mapping.load(
                "testcases"
            )
        )

        count = 0

        with open(
            self.manifest_file,
            "r"
        ) as f:

            manifest = json.load(f)

        for row in manifest:

            linked_type = (
                row.get("linked_type")
            )

            if linked_type != "tcversion":

                logger.info(
                    f"Skipping attachment "
                    f"{row.get('filename')} "
                    f"linked to "
                    f"{linked_type}"
                )

                continue

            tl_testcase_id = str(
                row.get("linked_id")
            )

            bs_testcase_id = (
                testcase_mapping.get(
                    tl_testcase_id
                )
            )

            if not bs_testcase_id:

                logger.warning(
                    f"Missing testcase mapping "
                    f"for attachment "
                    f"{row.get('filename')}"
                )

                continue

            local_path = (
                self.attachment_root /
                row.get("relative_path")
            )

            if not local_path.exists():

                logger.warning(
                    f"Attachment file missing: "
                    f"{local_path}"
                )

                continue

            logger.info(
                f"Uploading attachment: "
                f"{row.get('filename')}"
            )

            with open(
                local_path,
                "rb"
            ) as file_handle:

                files = {
                    "file":
                        file_handle
                }

                data = {
                    "entity_id":
                        bs_testcase_id,

                    "entity_type":
                        "test_case" # testcase
                }

                response = (
                    self.client.upload_file(
                        "attachments",
                        files,
                        data
                    )
                )

            bs_attachment_id = (
                response.get("id")
            )

            self.mapping.add(
                "attachments",
                row["tl_attachment_id"],
                bs_attachment_id
            )

            count += 1

        logger.info(
            f"Imported {count} attachments"
        )

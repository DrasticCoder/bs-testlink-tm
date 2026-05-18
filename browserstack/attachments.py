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

        project_mapping = (
            self.mapping.load(
                "projects"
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

            if linked_type not in [
                "tcversion",
                "testcase_version",
                "testcase"
            ]:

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

            bs_project_id = (
                project_mapping.get(
                    str(
                        row.get("project_id")
                    )
                )
            )

            if not bs_testcase_id:

                logger.warning(
                    f"Missing testcase mapping "
                    f"for attachment "
                    f"{row.get('filename')}"
                )

                continue

            if not bs_project_id:

                logger.warning(
                    f"Missing project mapping "
                    f"for attachment "
                    f"{row.get('filename')}"
                )

                continue

            local_path = (
                self.attachment_root /
                row.get("relative_path")
            )

            if not local_path.exists():

                local_path = (
                    self._find_existing_path(row)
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
                        (
                            row.get("filename"),
                            file_handle,
                            row.get("file_type")
                        )
                }

                data = {
                    "inline": "false"
                }

                endpoint = (
                    f"projects/"
                    f"{bs_project_id}/"
                    f"test-cases/"
                    f"{bs_testcase_id}/"
                    f"attachments"
                )

                try:

                    response = (
                        self.client.upload_file(
                            endpoint,
                            files,
                            data
                        )
                    )

                except Exception as e:

                    logger.warning(
                        f"Failed uploading attachment "
                        f"{row.get('filename')}: "
                        f"{e}"
                    )

                    continue

            bs_attachment_id = (
                response.get("id")
                or response.get(
                    "attachment",
                    {}
                ).get("id")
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

    def _find_existing_path(
        self,
        row
    ):

        relative_path = Path(
            row.get("relative_path") or ""
        )

        candidates = [
            self.attachment_root /
            relative_path.parent,

            self.attachment_root /
            str(row.get("source_fk_table") or "") /
            str(row.get("source_fk_id") or "") /
            relative_path.name,
        ]

        for candidate in candidates:

            if candidate.is_file():
                return candidate

        return (
            self.attachment_root /
            relative_path
        )

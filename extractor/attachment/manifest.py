import json

from pathlib import Path

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


FK_TABLE_MAPPING = {

    "nodes_hierarchy": "testsuite",

    "tcversions": "tcversion",

    "testprojects": "testproject",

    "executions": "execution",

    "builds": "build",

    "testplans": "testplan"
}


class AttachmentManifestBuilder:

    def __init__(
        self,
        connection,
        table_prefix
    ):

        self.connection = connection

        self.table_prefix = table_prefix

        self.output_file = (
            Path("output") /
            "attachments" /
            "manifest.json"
        )

    # =====================================================
    # MAIN
    # =====================================================

    def build(self):

        milestone(
            logger,
            "Building attachment manifest"
        )

        attachments_table = (
            f"{self.table_prefix}attachments"
        )

        # =====================================================
        # DEBUG SCHEMA
        # =====================================================

        with self.connection.cursor() as cursor:

            cursor.execute(
                f"DESCRIBE {attachments_table}"
            )

            columns = cursor.fetchall()

        logger.info(
            f"Attachment schema: {columns}"
        )

        # =====================================================
        # QUERY
        # =====================================================

        query = f"""
        SELECT
            a.id AS attachment_id,
            a.fk_id,
            a.fk_table,
            a.file_name,
            a.file_path,
            a.file_size,
            a.file_type,
            a.title,
            a.description,
            a.date_added

        FROM {attachments_table} a
        """

        with self.connection.cursor() as cursor:

            cursor.execute(query)

            rows = cursor.fetchall()

        logger.info(
            f"Fetched {len(rows)} attachments"
        )

        # =====================================================
        # BUILD MANIFEST
        # =====================================================

        manifest = []

        for row in rows:

            linked_type = (
                FK_TABLE_MAPPING.get(
                    row.get("fk_table"),
                    "unknown"
                )
            )

            relative_path = (
                row.get("file_name")
            )

            # ==========================================
            # SOME TESTLINK INSTALLATIONS
            # STORE REAL PATHS
            # ==========================================

            if row.get("file_path"):

                relative_path = (
                    f"{row.get('file_path').rstrip('/')}/"
                    f"{row.get('file_name')}"
                )

            manifest.append({

                # ======================================
                # TESTLINK
                # ======================================

                "tl_attachment_id":
                    row.get("attachment_id"),

                "linked_id":
                    row.get("fk_id"),

                "linked_type":
                    linked_type,

                # ======================================
                # FILE
                # ======================================

                "filename":
                    row.get("file_name"),

                "relative_path":
                    relative_path,

                "file_size":
                    row.get("file_size"),

                "file_type":
                    row.get("file_type"),

                "title":
                    row.get("title"),

                "description":
                    row.get("description"),

                "date_added":
                    str(
                        row.get("date_added")
                    ),

                # ======================================
                # BROWSERSTACK
                # ======================================

                "browserstack_attachment_id":
                    None,

                "migration_status":
                    "pending"
            })

        # =====================================================
        # WRITE MANIFEST
        # =====================================================

        self.output_file.parent.mkdir(
            parents=True,
            exist_ok=True
        )

        with open(
            self.output_file,
            "w"
        ) as f:

            json.dump(
                manifest,
                f,
                indent=2
            )

        logger.info(
            f"Manifest created: "
            f"{self.output_file}"
        )

        return str(self.output_file)

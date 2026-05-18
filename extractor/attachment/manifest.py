import json

from decimal import Decimal

from pathlib import Path

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


FK_TABLE_MAPPING = {

    "nodes_hierarchy": "node",

    "tcversions": "tcversion",

    "testprojects": "testproject",

    "executions": "execution",

    "execution_tcsteps": "execution_step",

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

            resolved_link = (
                self._resolve_link(row)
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
                    row.get("file_path")
                )

            manifest.append({

                # ======================================
                # TESTLINK
                # ======================================

                "tl_attachment_id":
                    row.get("attachment_id"),

                "linked_id":
                    self._json_safe(
                        resolved_link.get(
                            "linked_id"
                        )
                    ),

                "linked_type":
                    resolved_link.get(
                        "linked_type"
                    ),

                "source_fk_id":
                    self._json_safe(
                        row.get("fk_id")
                    ),

                "source_fk_table":
                    row.get("fk_table"),

                "project_id":
                    self._json_safe(
                        resolved_link.get(
                            "project_id"
                        )
                    ),

                # ======================================
                # FILE
                # ======================================

                "filename":
                    row.get("file_name"),

                "relative_path":
                    relative_path,

                "file_size":
                    self._json_safe(
                        row.get("file_size")
                    ),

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

        temp_file = self.output_file.with_suffix(
            ".json.tmp"
        )

        with open(
            temp_file,
            "w"
        ) as f:

            json.dump(
                manifest,
                f,
                indent=2,
                default=str
            )

        temp_file.replace(
            self.output_file
        )

        logger.info(
            f"Manifest created: "
            f"{self.output_file}"
        )

        return str(self.output_file)

    def _json_safe(
        self,
        value
    ):

        if isinstance(value, Decimal):
            return int(value)

        return value

    # =====================================================
    # LINK RESOLUTION
    # =====================================================

    def _resolve_link(
        self,
        row
    ):

        fk_table = row.get("fk_table")
        fk_id = row.get("fk_id")

        if fk_table == "nodes_hierarchy":
            return self._resolve_node_link(
                fk_id
            )

        if fk_table == "tcversions":
            return self._resolve_tcversion_link(
                fk_id
            )

        if fk_table == "execution_tcsteps":
            return self._resolve_execution_step_link(
                fk_id
            )

        return {
            "linked_type":
                FK_TABLE_MAPPING.get(
                    fk_table,
                    "unknown"
                ),

            "linked_id":
                fk_id,

            "project_id":
                None
        }

    def _resolve_node_link(
        self,
        node_id
    ):

        query = f"""
        SELECT
            nh.id,
            nt.description AS node_type,
            CASE
                WHEN nt.description = 'testcase' THEN (
                    SELECT tcv.id
                    FROM {self.table_prefix}nodes_hierarchy version_node
                    JOIN {self.table_prefix}tcversions tcv
                        ON tcv.id = version_node.id
                    WHERE version_node.parent_id = nh.id
                    ORDER BY tcv.version DESC, tcv.id DESC
                    LIMIT 1
                )
                WHEN nt.description = 'testcase_version' THEN nh.id
                ELSE nh.id
            END AS linked_id,
            CASE
                WHEN nt.description = 'testcase' THEN (
                    SELECT suite_node.parent_id
                    FROM {self.table_prefix}nodes_hierarchy suite_node
                    WHERE suite_node.id = nh.parent_id
                )
                WHEN nt.description = 'testcase_version' THEN (
                    SELECT suite_node.parent_id
                    FROM {self.table_prefix}nodes_hierarchy version_node
                    JOIN {self.table_prefix}nodes_hierarchy testcase_node
                        ON testcase_node.id = version_node.parent_id
                    JOIN {self.table_prefix}nodes_hierarchy suite_node
                        ON suite_node.id = testcase_node.parent_id
                    WHERE version_node.id = nh.id
                )
                WHEN nt.description = 'testsuite' THEN (
                    SELECT parent_id
                    FROM {self.table_prefix}nodes_hierarchy suite_node
                    WHERE suite_node.id = nh.id
                )
                WHEN nt.description = 'testproject' THEN nh.id
                ELSE NULL
            END AS project_id
        FROM {self.table_prefix}nodes_hierarchy nh
        JOIN {self.table_prefix}node_types nt
            ON nt.id = nh.node_type_id
        WHERE nh.id = %s
        """

        with self.connection.cursor() as cursor:

            cursor.execute(query, (node_id,))

            resolved = cursor.fetchone()

        if not resolved:
            return {
                "linked_type": "unknown",
                "linked_id": node_id,
                "project_id": None
            }

        linked_type = resolved.get("node_type")

        if linked_type == "testcase":
            linked_type = "testcase_version"

        return {
            "linked_type":
                linked_type,

            "linked_id":
                resolved.get("linked_id"),

            "project_id":
                resolved.get("project_id")
        }

    def _resolve_tcversion_link(
        self,
        tcversion_id
    ):

        query = f"""
        SELECT
            suite_node.parent_id AS project_id
        FROM {self.table_prefix}nodes_hierarchy version_node
        JOIN {self.table_prefix}nodes_hierarchy testcase_node
            ON testcase_node.id = version_node.parent_id
        JOIN {self.table_prefix}nodes_hierarchy suite_node
            ON suite_node.id = testcase_node.parent_id
        WHERE version_node.id = %s
        """

        with self.connection.cursor() as cursor:

            cursor.execute(query, (tcversion_id,))

            resolved = cursor.fetchone()

        return {
            "linked_type": "testcase_version",
            "linked_id": tcversion_id,
            "project_id": (
                resolved or {}
            ).get("project_id")
        }

    def _resolve_execution_step_link(
        self,
        execution_step_id
    ):

        query = f"""
        SELECT
            e.tcversion_id,
            suite_node.parent_id AS project_id
        FROM {self.table_prefix}execution_tcsteps ets
        JOIN {self.table_prefix}executions e
            ON e.id = ets.execution_id
        JOIN {self.table_prefix}nodes_hierarchy version_node
            ON version_node.id = e.tcversion_id
        JOIN {self.table_prefix}nodes_hierarchy testcase_node
            ON testcase_node.id = version_node.parent_id
        JOIN {self.table_prefix}nodes_hierarchy suite_node
            ON suite_node.id = testcase_node.parent_id
        WHERE ets.id = %s
        """

        with self.connection.cursor() as cursor:

            cursor.execute(query, (execution_step_id,))

            resolved = cursor.fetchone()

        if not resolved:
            return {
                "linked_type": "execution_step",
                "linked_id": execution_step_id,
                "project_id": None
            }

        return {
            "linked_type": "testcase_version",
            "linked_id": resolved.get("tcversion_id"),
            "project_id": resolved.get("project_id")
        }

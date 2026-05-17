import json
from pathlib import Path

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


class ExtractionOrchestrator:

    def __init__(
        self,
        extractor,
        connection,
        table_prefix
    ):

        self.extractor = extractor

        self.connection = connection

        self.table_prefix = table_prefix

        self.output_dir = (
            Path("output") /
            "entities"
        )

        self.output_dir.mkdir(
            parents=True,
            exist_ok=True
        )

    def run(self):

        milestone(
            logger,
            "Canonical Entity Extraction"
        )

        self.export_projects()

        self.export_testcases()

        self.export_testsuites()

        self.export_testplans()

        self.export_builds()

        self.export_users()

        self.export_executions()

        self.export_custom_fields()

        self.export_testcase_steps()

        self.export_testcase_keywords()

        self.export_custom_field_values()

    # =====================================================
    # PROJECTS
    # =====================================================

    def export_projects(self):

        query = f"""
        SELECT
            tp.id,
            nh.name,
            tp.notes,
            tp.prefix,
            tp.active,
            tp.is_public
        FROM {self.table_prefix}testprojects tp
        JOIN {self.table_prefix}nodes_hierarchy nh
            ON nh.id = tp.id
        """

        output_file = (
            self.output_dir /
            "projects.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    # =====================================================
    # TESTCASES
    # =====================================================
    def export_testcases(self):
        query = f"""
        SELECT
            tcv.id AS version_id,

            tc_node.id AS testcase_id,

            tc_node.name AS name,

            tc_node.parent_id AS testsuite_id,

            (
                SELECT parent_id
                FROM {self.table_prefix}nodes_hierarchy suite_node
                WHERE suite_node.id = tc_node.parent_id
            ) AS project_id,

            tcv.tc_external_id,
            tcv.summary,
            tcv.preconditions,
            tcv.importance,
            tcv.execution_type,
            tcv.active,
            tcv.version,
            tcv.creation_ts

        FROM {self.table_prefix}tcversions tcv

        JOIN {self.table_prefix}nodes_hierarchy version_node
            ON version_node.id = tcv.id

        JOIN {self.table_prefix}nodes_hierarchy tc_node
            ON tc_node.id = version_node.parent_id
        """

        output_file = (
            self.output_dir /
            "testcases.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )
    # =====================================================
    # TESTSUITES
    # =====================================================

    def export_testsuites(self):
        query = f"""
        SELECT
            ts.id,
            nh.name,
            nh.parent_id,

            (
                SELECT parent_id
                FROM {self.table_prefix}nodes_hierarchy parent_suite
                WHERE parent_suite.id = nh.parent_id
            ) AS project_id,

            ts.details

        FROM {self.table_prefix}testsuites ts

        JOIN {self.table_prefix}nodes_hierarchy nh
            ON nh.id = ts.id
        """

        output_file = (
            self.output_dir /
            "testsuites.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    # =====================================================
    # TESTPLANS
    # =====================================================

    def export_testplans(self):

        query = f"""
        SELECT
            tp.id,
            nh.name,
            tp.testproject_id,
            tp.notes,
            tp.active,
            tp.is_public
        FROM {self.table_prefix}testplans tp
        JOIN {self.table_prefix}nodes_hierarchy nh
            ON nh.id = tp.id
        """

        output_file = (
            self.output_dir /
            "testplans.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    # =====================================================
    # BUILDS
    # =====================================================

    def export_builds(self):

        query = f"""
        SELECT
            id,
            testplan_id,
            name,
            notes,
            active,
            is_open,
            creation_ts
        FROM {self.table_prefix}builds
        """

        output_file = (
            self.output_dir /
            "builds.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    # =====================================================
    # USERS
    # =====================================================

    def export_users(self):

        query = f"""
        SELECT
            id,
            login,
            email,
            first,
            last,
            active
        FROM {self.table_prefix}users
        """

        output_file = (
            self.output_dir /
            "users.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    # =====================================================
    # EXECUTIONS
    # =====================================================

    def export_executions(self):

        query = f"""
        SELECT
            id,
            build_id,
            tester_id,
            execution_ts,
            status,
            testplan_id,
            tcversion_id,
            notes
        FROM {self.table_prefix}executions
        """

        output_file = (
            self.output_dir /
            "executions.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    # =====================================================
    # CUSTOM FIELDS
    # =====================================================

    def export_custom_fields(self):

        query = f"""
        SELECT
            id,
            name,
            label,
            type,
            possible_values,
            default_value
        FROM {self.table_prefix}custom_fields
        """

        output_file = (
            self.output_dir /
            "custom_fields.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    # =====================================================
    # STREAMING WRITER
    # =====================================================

    def _stream_to_ndjson(
        self,
        query,
        output_file,
        batch_size=1000
    ):

        logger.info(
            f"Exporting -> {output_file.name}"
        )

        total = 0

        with self.connection.cursor() as cursor:

            cursor.execute(query)

            with open(
                output_file,
                "w"
            ) as f:

                while True:

                    rows = cursor.fetchmany(
                        batch_size
                    )

                    if not rows:
                        break

                    for row in rows:

                        f.write(
                            json.dumps(
                                row,
                                default=str
                            )
                            + "\n"
                        )

                        total += 1

        logger.info(
            f"Exported {total} rows -> "
            f"{output_file.name}"
        )

    def export_testcase_steps(self):

        query = f"""
        SELECT
            id AS tcversion_id,
            step_number,
            actions,
            expected_results,
            execution_type

        FROM {self.table_prefix}tcsteps
        """

        output_file = (
            self.output_dir /
            "testcase_steps.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    def export_testcase_keywords(self):
        query = f"""
        SELECT
            tk.testcase_id,
            k.keyword
        FROM {self.table_prefix}testcase_keywords tk
        JOIN {self.table_prefix}keywords k
            ON tk.keyword_id = k.id
        """

        output_file = (
            self.output_dir /
            "testcase_keywords.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

    def export_custom_field_values(self):
        query = f"""
        SELECT
            cdv.node_id,
            cf.name AS field_name,
            cdv.value
        FROM {self.table_prefix}cfield_design_values cdv
        JOIN {self.table_prefix}custom_fields cf
            ON cdv.field_id = cf.id
        """

        output_file = (
            self.output_dir /
            "custom_field_values.ndjson"
        )

        self._stream_to_ndjson(
            query,
            output_file
        )

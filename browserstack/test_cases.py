import json
from collections import defaultdict

from utils.logger import (
    get_logger,
    milestone
)

from browserstack.mapping import (
    MappingManager
)

logger = get_logger(__name__)


PRIORITY_MAPPING = {
    1: "Low",
    2: "Medium",
    3: "High",
    4: "Critical"
}


class BrowserStackTestCaseImporter:

    def __init__(
        self,
        client,
        testcase_file,
        testcase_steps_file,
        testcase_keywords_file,
        custom_fields_file,
        folder_mapping_file,
        project_mapping_file
    ):

        self.client = client

        self.testcase_file = testcase_file

        self.testcase_steps_file = (
            testcase_steps_file
        )

        self.testcase_keywords_file = (
            testcase_keywords_file
        )

        self.custom_fields_file = (
            custom_fields_file
        )

        self.folder_mapping = (
            self._load_mapping(
                folder_mapping_file
            )
        )

        self.project_mapping = (
            self._load_mapping(
                project_mapping_file
            )
        )

        self.mapping = MappingManager()

    # =====================================================
    # MAIN
    # =====================================================

    def import_testcases(self):

        milestone(
            logger,
            "Importing Test Cases"
        )

        testcase_steps = (
            self._load_testcase_steps()
        )

        testcase_keywords = (
            self._load_keywords()
        )

        testcase_custom_fields = (
            self._load_custom_fields()
        )

        count = 0

        with open(
            self.testcase_file,
            "r"
        ) as f:

            for line in f:

                testcase = json.loads(line)

                folder_id = (
                    self.folder_mapping.get(
                        str(
                            testcase.get("testsuite_id")
                        )
                    )
                )

                if not folder_id:

                    logger.warning(
                        f"Folder mapping missing "
                        f"for testcase "
                        f"{testcase.get('id')}"
                    )

                    continue

                payload = (
                    self._build_payload(
                        testcase,
                        testcase_steps,
                        testcase_keywords,
                        testcase_custom_fields
                    )
                )

                bs_project_id = (
                    self.project_mapping.get(
                        str(
                            testcase.get(
                                "project_id"
                            )
                        )
                    )
                )

                if not bs_project_id:

                    logger.warning(
                        f"Missing BS project mapping "
                        f"for testcase "
                        f"{testcase.get('id')}"
                    )

                    continue

                endpoint = (
                    f"projects/"
                    f"{bs_project_id}/"
                    f"folders/"
                    f"{folder_id}/"
                    f"test-cases"
                )

                response = self.client.post(
                    endpoint,
                    payload
                )

                test_case = (
                    response.get(
                        "data",
                        {}
                    ).get(
                        "test_case",
                        {}
                    )
                )

                bs_id = (
                    test_case.get(
                        "identifier"
                    )
                )

                self.mapping.add(
                    "testcases",
                    testcase["version_id"],
                    bs_id
                )

                count += 1

        logger.info(
            f"Imported {count} testcases"
        )

    # =====================================================
    # PAYLOAD
    # =====================================================

    def _build_payload(
        self,
        testcase,
        testcase_steps,
        testcase_keywords,
        testcase_custom_fields
    ):

        tc_id = testcase["version_id"]

        steps = []

        for step in testcase_steps.get(
            tc_id,
            []
        ):

            steps.append({

                "step":
                    step.get("actions") or "",

                "expected_result":
                    step.get(
                        "expected_results"
                    ) or ""
            })

        payload = {

            "test_case": {

                "name":
                    testcase.get("name"),

                "description":
                    testcase.get("summary") or "",

                "preconditions":
                    testcase.get(
                        "preconditions"
                    ) or "",

                "priority":
                    PRIORITY_MAPPING.get(
                        testcase.get(
                            "importance"
                        ),
                        "Medium"
                    ),

                "tags":
                    testcase_keywords.get(
                        testcase["testcase_id"],
                        []
                    ),

                "steps":
                    steps,

                "custom_fields":
                    testcase_custom_fields.get(
                        tc_id,
                        {}
                    )
            }
        }

        return payload

    # =====================================================
    # HELPERS
    # =====================================================

    def _load_testcase_steps(self):

        grouped = defaultdict(list)

        with open(
            self.testcase_steps_file,
            "r"
        ) as f:

            for line in f:

                row = json.loads(line)

                grouped[
                    row["tcversion_id"]
                ].append(row)

        return grouped

    def _load_keywords(self):

        grouped = defaultdict(list)

        with open(
            self.testcase_keywords_file,
            "r"
        ) as f:

            for line in f:

                row = json.loads(line)

                grouped[
                    row["testcase_id"]
                ].append(
                    row["keyword"]
                )

        return grouped

    def _load_custom_fields(self):

        grouped = defaultdict(dict)

        with open(
            self.custom_fields_file,
            "r"
        ) as f:

            for line in f:

                row = json.loads(line)

                grouped[
                    row["node_id"]
                ][
                    row["field_name"]
                ] = row["value"]

        return grouped

    def _load_mapping(
        self,
        path
    ):

        with open(path, "r") as f:
            return json.load(f)

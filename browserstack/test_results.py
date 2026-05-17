import json

from utils.logger import (
    get_logger,
    milestone
)

from browserstack.mapping import (
    MappingManager
)

logger = get_logger(__name__)


STATUS_MAPPING = {
    "p": "passed",
    "f": "failed",
    "b": "blocked",
    "n": "not_tested"
}


class BrowserStackTestResultImporter:

    def __init__(
        self,
        client,
        input_file
    ):

        self.client = client

        self.input_file = input_file

        self.mapping = MappingManager()

    def import_results(self):
        milestone(
            logger,
            "Importing Test Results"
        )

        testcase_mapping = (
            self.mapping.load(
                "testcases"
            )
        )

        run_mapping = (
            self.mapping.load(
                "testruns"
            )
        )

        count = 0

        with open(
            self.input_file,
            "r"
        ) as f:

            for line in f:

                row = json.loads(line)

                bs_testcase_id = (
                    testcase_mapping.get(
                        str(
                            row.get(
                                "tcversion_id"
                            )
                        )
                    )
                )

                bs_run_id = (
                    run_mapping.get(
                        str(
                            row.get(
                                "build_id"
                            )
                        )
                    )
                )

                if not bs_testcase_id:
                    continue

                if not bs_run_id:
                    continue

                payload = {

                    "result": {

                        "test_case_id":
                            bs_testcase_id,

                        "status":
                            STATUS_MAPPING.get(
                                row.get("status"),
                                "not_tested"
                            ),

                        "comment":
                            row.get("notes") or ""
                    }
                }

                endpoint = (
                    f"test-runs/"
                    f"{bs_run_id}/results"
                )

                response = self.client.post(
                    endpoint,
                    payload
                )

                logger.info(response)

                result_id = response.get(
                    "result",
                    {}
                ).get("identifier")

                self.mapping.add(
                    "results",
                    row["id"],
                    result_id
                )

                count += 1

        logger.info(
            f"Imported {count} results"
        )
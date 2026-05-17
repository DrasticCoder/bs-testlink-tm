import json

from utils.logger import (
    get_logger,
    milestone
)

from browserstack.mapping import (
    MappingManager
)

logger = get_logger(__name__)


class BrowserStackTestRunImporter:

    def __init__(
        self,
        client,
        testplans_file,
        builds_file
    ):

        self.client = client

        self.testplans_file = (
            testplans_file
        )

        self.builds_file = (
            builds_file
        )

        self.mapping = MappingManager()

    def import_test_runs(self):

        milestone(
            logger,
            "Importing Test Runs"
        )

        project_mapping = (
            self.mapping.load(
                "projects"
            )
        )

        testplan_mapping = (
            self.mapping.load(
                "testplans"
            )
        )

        with open(
            self.builds_file,
            "r"
        ) as f:

            for line in f:

                build = json.loads(line)

                project_id = (
                    project_mapping.get(
                        str(
                            build.get(
                                "project_id"
                            )
                        )
                    )
                )

                testplan_id = (
                    testplan_mapping.get(
                        str(
                            build.get(
                                "testplan_id"
                            )
                        )
                    )
                )

                if not project_id:
                    logger.warning(
                        f"Missing project mapping "
                        f"for build {build.get('id')}"
                    )
                    continue

                if not testplan_id:
                    logger.warning(
                        f"Missing testplan mapping "
                        f"for build {build.get('id')}"
                    )
                    continue

                payload = {
                    "test_run": {
                        "name":
                            build.get("name"),
                        "description":
                            build.get("notes", ""),
                        "test_plan_id":
                            testplan_id
                    }
                }

                endpoint = (
                    f"projects/"
                    f"{project_id}/"
                    f"test-runs"
                )

                response = self.client.post(
                    endpoint,
                    payload
                )

                bs_run_id = (
                    response.get(
                        "test_run",
                        {}
                    ).get("identifier")
                )

                self.mapping.add(
                    "testruns",
                    build["id"],
                    bs_run_id
                )

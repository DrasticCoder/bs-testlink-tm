import json

from utils.logger import (
    get_logger,
    milestone
)

from browserstack.mapping import (
    MappingManager
)

logger = get_logger(__name__)


class BrowserStackTestPlanImporter:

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

    def import_testplans(self):

        milestone(
            logger,
            "Importing Test Plans"
        )

        imported = 0

        with open(
            self.input_file,
            "r"
        ) as f:

            for line in f:

                plan = json.loads(line)

                bs_project_id = next(
                    iter(
                        self.project_mapping.values()
                    )
                )

                payload = {

                    "test_plan": {

                        "name":
                            plan.get("name"),

                        "description":
                            plan.get(
                                "notes",
                                ""
                            )
                    }
                }

                logger.info(
                    f"Creating testplan: "
                    f"{plan.get('name')}"
                )

                try:

                    response = self.client.post(

                        f"projects/"
                        f"{bs_project_id}/"
                        f"test-plans",

                        payload
                    )

                    logger.info(response)

                    test_plan = (
                        response.get(
                            "test_plan",
                            {}
                        )
                    )

                    bs_id = (
                        test_plan.get(
                            "identifier"
                        )
                    )

                    if not bs_id:

                        logger.warning(
                            f"No testplan ID "
                            f"returned"
                        )

                        continue

                    self.mapping.add(
                        "testplans",
                        plan["id"],
                        bs_id
                    )

                    logger.info(
                        f"Mapped testplan "
                        f"{plan['id']} "
                        f"-> {bs_id}"
                    )

                    imported += 1

                except Exception as e:

                    logger.warning(
                        f"Skipping testplan "
                        f"{plan.get('name')}: "
                        f"{str(e)}"
                    )

                    continue

        logger.info(
            f"Imported {imported} "
            f"testplans"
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

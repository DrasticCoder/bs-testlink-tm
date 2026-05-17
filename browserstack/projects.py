import json

from utils.logger import (
    get_logger,
    milestone
)

from browserstack.mapping import (
    MappingManager
)

logger = get_logger(__name__)


class BrowserStackProjectImporter:

    def __init__(
        self,
        client,
        input_file
    ):

        self.client = client

        self.input_file = input_file

        self.mapping = MappingManager()

    # =====================================================
    # MAIN
    # =====================================================

    def import_projects(self):

        milestone(
            logger,
            "Importing BrowserStack Projects"
        )

        imported = 0

        with open(
            self.input_file,
            "r"
        ) as f:

            for line in f:

                project = json.loads(line)

                project_name = (
                    project.get("name")
                )

                payload = {
                    "project": {

                        "name":
                            project_name,

                        "description":
                            project.get(
                                "notes",
                                ""
                            )
                    }
                }

                logger.info(
                    f"Creating project: "
                    f"{payload}"
                )

                bs_project_id = None

                # ==========================================
                # TRY CREATE
                # ==========================================

                try:

                    response = self.client.post(
                        "projects",
                        payload
                    )

                    logger.info(
                        f"Project response: "
                        f"{response}"
                    )

                    bs_project_id = (
                        response.get(
                            "project",
                            {}
                        ).get(
                            "identifier"
                        )
                    )

                # ==========================================
                # PROJECT EXISTS
                # ==========================================

                except Exception as e:

                    logger.warning(
                        f"Project already exists "
                        f"or cannot be created: "
                        f"{str(e)}"
                    )

                    logger.info(
                        "Trying to reuse existing project"
                    )

                    try:

                        existing = self.client.get(
                            "projects"
                        )

                        for bs_project in existing.get(
                            "projects",
                            []
                        ):

                            if (
                                bs_project.get("name")
                                ==
                                project_name
                            ):

                                bs_project_id = (
                                    bs_project.get(
                                        "identifier"
                                    )
                                )

                                logger.info(
                                    f"Reusing existing "
                                    f"project: "
                                    f"{bs_project_id}"
                                )

                                break

                    except Exception as inner_e:

                        logger.error(
                            f"Failed fetching existing "
                            f"projects: {inner_e}"
                        )

                # ==========================================
                # SAVE MAPPING
                # ==========================================

                if not bs_project_id:

                    logger.error(
                        f"Could not map project: "
                        f"{project_name}"
                    )

                    continue

                self.mapping.add(
                    "projects",
                    project["id"],
                    bs_project_id
                )

                logger.info(
                    f"Mapped projects: "
                    f"{project['id']} "
                    f"-> {bs_project_id}"
                )

                imported += 1

        logger.info(
            f"Imported {imported} projects"
        )

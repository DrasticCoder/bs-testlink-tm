from browserstack.client import (
    BrowserStackClient
)

from browserstack.projects import (
    BrowserStackProjectImporter
)

from browserstack.test_runs import (
    BrowserStackTestRunImporter
)

from browserstack.folders import (
    BrowserStackFolderImporter
)

from browserstack.test_cases import (
    BrowserStackTestCaseImporter
)

from browserstack.test_plans import (
    BrowserStackTestPlanImporter
)

from browserstack.test_results import (
    BrowserStackTestResultImporter
)

from browserstack.custom_fields import (
    BrowserStackCustomFieldImporter
)

from browserstack.attachments import (
    BrowserStackAttachmentImporter
)

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


class MigrationOrchestrator:

    def __init__(
        self,
        username,
        access_key
    ):

        self.client = (
            BrowserStackClient(
                username,
                access_key
            )
        )

    def run(self):

        milestone(
            logger,
            "Starting BrowserStack Migration"
        )

        # =================================================
        # PROJECTS
        # =================================================

        project_importer = (
            BrowserStackProjectImporter(
                self.client,
                "output/entities/projects.ndjson"
            )
        )

        project_importer.import_projects()

        # =================================================
        # FOLDERS
        # =================================================

        folder_importer = (
            BrowserStackFolderImporter(
                self.client,
                "output/entities/testsuites.ndjson",
                "mappings/projects.json"
            )
        )

        folder_importer.import_folders()

        # =================================================
        # CUSTOM FIELDS
        # =================================================

        custom_field_importer = (
            BrowserStackCustomFieldImporter(
                self.client,
                "output/entities/custom_fields.ndjson"
            )
        )

        custom_field_importer.import_custom_fields()

        # =================================================
        # TEST CASES
        # =================================================

        testcase_importer = (
            BrowserStackTestCaseImporter(
                self.client,
                "output/entities/testcases.ndjson",
                "output/entities/testcase_steps.ndjson",
                "output/entities/testcase_keywords.ndjson",
                "output/entities/custom_field_values.ndjson",
                "mappings/folders.json",
                "mappings/projects.json"
            )
        )

        testcase_importer.import_testcases()

        # =====================================================
        # TEST PLANS
        # =====================================================

        testplan_importer = (
            BrowserStackTestPlanImporter(

                self.client,

                "output/entities/testplans.ndjson",

                "mappings/projects.json"
            )
        )

        testplan_importer.import_testplans()

        # =================================================
        # TEST RUNS
        # =================================================

        run_importer = (
            BrowserStackTestRunImporter(
                self.client,
                "output/entities/testplans.ndjson",
                "output/entities/builds.ndjson"
            )
        )

        testplan_importer.import_testplans()

        run_importer.import_test_runs()

        # =================================================
        # TEST RESULTS
        # =================================================

        result_importer = (
            BrowserStackTestResultImporter(
                self.client,
                "output/entities/executions.ndjson"
            )
        )

        result_importer.import_results()

        # =================================================
        # ATTACHMENTS
        # =================================================

        attachment_importer = (
            BrowserStackAttachmentImporter(
                self.client,
                "output/attachments/manifest.json",
                "output/attachments/files"
            )
        )

        attachment_importer.import_attachments()

        milestone(
            logger,
            "BrowserStack Migration Completed"
        )

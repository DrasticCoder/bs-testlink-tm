import json

from utils.logger import (
    get_logger,
    milestone
)

from browserstack.mapping import (
    MappingManager
)

logger = get_logger(__name__)


FIELD_TYPE_MAPPING = {

    0: "string",
    1: "text",
    2: "dropdown",
    3: "boolean",
    4: "user",
    5: "date",
    6: "url",
    7: "int"
}


class BrowserStackCustomFieldImporter:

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

    def import_custom_fields(self):

        milestone(
            logger,
            "Importing Custom Fields"
        )

        imported = 0
        skipped = 0

        with open(
            self.input_file,
            "r"
        ) as f:

            for line in f:

                field = json.loads(line)

                payload = {

                    "custom_field": {

                        "name":
                            field.get("label")
                            or field.get("name"),

                        "field_type":
                            FIELD_TYPE_MAPPING.get(
                                field.get("type"),
                                "string"
                            )
                    }
                }

                try:

                    response = self.client.post(
                        "custom-fields",
                        payload
                    )

                    custom_field = response.get(
                        "custom_field",
                        {}
                    )

                    bs_id = (
                        custom_field.get(
                            "identifier"
                        )
                        or
                        custom_field.get(
                            "id"
                        )
                    )

                    if bs_id:

                        self.mapping.add(
                            "custom_fields",
                            field["id"],
                            bs_id
                        )

                        imported += 1

                        logger.info(
                            f"Imported custom field: "
                            f"{field.get('name')}"
                        )

                    else:

                        skipped += 1

                        logger.warning(
                            f"Custom field creation "
                            f"returned no ID: "
                            f"{field.get('name')}"
                        )

                except Exception as e:

                    skipped += 1

                    logger.warning(
                        f"Skipping custom field "
                        f"{field.get('name')}: "
                        f"{str(e)}"
                    )

                    continue

        logger.info(
            f"Imported custom fields: "
            f"{imported}"
        )

        logger.info(
            f"Skipped custom fields: "
            f"{skipped}"
        )

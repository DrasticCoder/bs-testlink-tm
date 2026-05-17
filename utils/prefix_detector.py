from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


TARGET_TABLES = [
    "attachments",
    "executions",
    "testprojects",
    "testsuites"
]


def detect_prefix(connection):

    milestone(
        logger,
        "Detecting table prefix"
    )

    try:

        with connection.cursor() as cursor:

            cursor.execute(
                "SHOW TABLES"
            )

            rows = cursor.fetchall()

        tables = []

        for row in rows:

            tables.extend(row.values())

        prefixes = []

        for table in tables:

            for target in TARGET_TABLES:

                if table.endswith(target):

                    prefix = (
                        table[:-len(target)]
                    )

                    prefixes.append(prefix)

        if not prefixes:

            logger.warning(
                "No prefix detected, "
                "defaulting to empty prefix"
            )

            return ""

        detected_prefix = max(
            set(prefixes),
            key=prefixes.count
        )

        logger.info(
            f"Detected prefix: "
            f"{detected_prefix or '[none]'}"
        )

        return detected_prefix

    except Exception as e:

        logger.exception(e)

        raise

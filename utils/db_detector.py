from utils.logger import get_logger, milestone

logger = get_logger(__name__)


def detect_mysql_variant(connection):

    milestone(logger, "Detecting DB variant")

    try:

        with connection.cursor() as cursor:

            cursor.execute(
                "SELECT VERSION() as version"
            )

            result = cursor.fetchone()

        version = result["version"]

        logger.info(f"DB Version: {version}")

        if "MariaDB" in version:

            logger.info("Detected MariaDB")

            return {
                "type": "mariadb",
                "version": version
            }

        logger.info("Detected MySQL")

        return {
            "type": "mysql",
            "version": version
        }

    except Exception as e:

        logger.exception(e)

        raise

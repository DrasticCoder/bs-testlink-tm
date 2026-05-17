import shutil
from pathlib import Path

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


def zip_configs():

    milestone(
        logger,
        "Creating config archive"
    )

    config_root = (
        Path("output") /
        "configs"
    )

    config_dir = (
        config_root /
        "files"
    )

    zip_target = (
        config_root /
        "configs"
    )

    shutil.make_archive(
        str(zip_target),
        "zip",
        config_dir
    )

    zip_file = f"{zip_target}.zip"

    logger.info(
        f"Created config archive: "
        f"{zip_file}"
    )

    # ==========================================
    # CLEANUP
    # ==========================================

    # if config_dir.exists():

    #     shutil.rmtree(config_dir)

    #     logger.info(
    #         "Removed temporary config files"
    #     )

    return zip_file
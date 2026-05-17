import shutil
from pathlib import Path

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


def zip_attachments():

    milestone(
        logger,
        "Creating attachment archive"
    )

    attachment_root = (
        Path("output") /
        "attachments"
    )

    attachment_dir = (
        attachment_root /
        "files"
    )

    zip_target = (
        attachment_root /
        "attachments"
    )

    shutil.make_archive(
        str(zip_target),
        "zip",
        attachment_dir
    )

    zip_file = f"{zip_target}.zip"

    logger.info(
        f"Created attachment archive: "
        f"{zip_file}"
    )

    # ==========================================
    # CLEANUP
    # ==========================================

    # if attachment_dir.exists():

    #     shutil.rmtree(attachment_dir)

    #     logger.info(
    #         "Removed temporary attachment files"
    #     )

    return zip_file

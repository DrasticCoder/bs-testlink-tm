import json
import shutil
from pathlib import Path

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


class ConfigExtractor:

    def __init__(self):

        self.output_dir = (
            Path("output") /
            "configs"
        )

        self.files_dir = (
            self.output_dir /
            "files"
        )

        self.manifest_file = (
            self.output_dir /
            "config_manifest.json"
        )

        self.output_dir.mkdir(
            parents=True,
            exist_ok=True
        )

        self.files_dir.mkdir(
            parents=True,
            exist_ok=True
        )

    def extract(
        self,
        config_files
    ):

        milestone(
            logger,
            "Extracting config files"
        )

        manifest = []

        for config_path in config_files:

            try:

                source = Path(config_path)

                if not source.exists():

                    logger.warning(
                        f"Config missing: "
                        f"{config_path}"
                    )

                    continue

                destination = (
                    self.files_dir /
                    source.name
                )

                shutil.copy2(
                    source,
                    destination
                )

                logger.info(
                    f"Copied config: "
                    f"{source}"
                )

                manifest.append({
                    "source_path":
                        str(source),

                    "copied_path":
                        str(destination),

                    "filename":
                        source.name
                })

            except Exception as e:

                logger.exception(e)

        with open(
            self.manifest_file,
            "w"
        ) as f:

            json.dump(
                manifest,
                f,
                indent=2
            )

        logger.info(
            f"Manifest generated: "
            f"{self.manifest_file}"
        )

        return {
            "manifest":
                str(self.manifest_file),

            "files_dir":
                str(self.files_dir)
        }

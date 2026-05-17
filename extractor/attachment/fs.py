import json
import shutil
import subprocess
import tempfile
from pathlib import Path

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


class FilesystemAttachmentExtractor:

    def __init__(self):

        self.output_dir = (
            Path("output") /
            "attachments"
        )

        self.files_dir = (
            self.output_dir /
            "files"
        )

        self.manifest_file = (
            self.output_dir /
            "attachment_manifest.json"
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
        upload_area
    ):

        milestone(
            logger,
            "Extracting attachments"
        )

        # ==========================================
        # DOCKER MODE
        # ==========================================

        if upload_area.startswith(
            "docker://"
        ):

            return self._extract_docker(
                upload_area
            )

        # ==========================================
        # LOCAL FILESYSTEM MODE
        # ==========================================

        return self._extract_local(
            upload_area
        )

    # =====================================================
    # DOCKER EXTRACTION
    # =====================================================

    def _extract_docker(
        self,
        upload_area
    ):

        try:

            docker_path = upload_area.replace(
                "docker://",
                ""
            )

            container_name, container_path = (
                docker_path.split(":", 1)
            )

            temp_dir = tempfile.mkdtemp()

            local_copy = (
                Path(temp_dir) /
                "upload_area"
            )

            logger.info(
                f"Copying upload_area "
                f"from container: "
                f"{container_name}"
            )

            command = [
                "docker",
                "cp",
                f"{container_name}:{container_path}",
                str(local_copy)
            ]

            subprocess.run(
                command,
                check=True
            )

            return self._copy_to_output(
                local_copy
            )

        except Exception as e:

            logger.exception(e)

            raise

    # =====================================================
    # LOCAL EXTRACTION
    # =====================================================

    def _extract_local(
        self,
        upload_area
    ):

        repository = Path(upload_area)

        if not repository.exists():

            raise Exception(
                f"Upload area missing: "
                f"{repository}"
            )

        return self._copy_to_output(
            repository
        )

    # =====================================================
    # COMMON COPY LOGIC
    # =====================================================

    def _copy_to_output(
        self,
        source_dir
    ):

        manifest = []

        for file in source_dir.rglob("*"):

            if not file.is_file():
                continue

            relative_path = (
                file.relative_to(source_dir)
            )

            destination = (
                self.files_dir /
                relative_path
            )

            destination.parent.mkdir(
                parents=True,
                exist_ok=True
            )

            shutil.copy2(
                file,
                destination
            )

            manifest.append({
                "source_path": str(file),
                "copied_path": str(destination),
                "filename": file.name,
                "relative_path": str(relative_path)
            })

            logger.info(
                f"Copied attachment: "
                f"{file.name}"
            )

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
            "Attachment manifest created"
        )

        return {
            "manifest":
                str(self.manifest_file),

            "files_dir":
                str(self.files_dir)
        }

from pathlib import Path
import subprocess
import tempfile

from utils.logger import (
    get_logger,
    milestone
)

logger = get_logger(__name__)


def resolve_config_path(path):

    if path.startswith("docker://"):

        return _resolve_docker_path(path)

    return path


def _resolve_docker_path(path):

    milestone(
        logger,
        "Resolving Docker config path"
    )

    try:

        docker_path = path.replace(
            "docker://",
            ""
        )

        container_name, container_file = (
            docker_path.split(":", 1)
        )

        temp_dir = tempfile.mkdtemp()

        local_file = (
            Path(temp_dir) /
            Path(container_file).name
        )

        command = [
            "docker",
            "cp",
            f"{container_name}:{container_file}",
            str(local_file)
        ]

        subprocess.run(
            command,
            check=True
        )

        logger.info(
            f"Copied docker config file: "
            f"{local_file}"
        )

        return str(local_file)

    except Exception as e:

        logger.exception(e)

        raise

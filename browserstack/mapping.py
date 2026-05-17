import json

from pathlib import Path

from utils.logger import (
    get_logger
)

logger = get_logger(__name__)


class MappingManager:

    def __init__(self):

        self.mapping_dir = Path(
            "mappings"
        )

        self.mapping_dir.mkdir(
            parents=True,
            exist_ok=True
        )

    # =====================================================
    # FILE
    # =====================================================

    def _file(
        self,
        entity
    ):

        return (
            self.mapping_dir /
            f"{entity}.json"
        )

    # =====================================================
    # LOAD
    # =====================================================

    def load(
        self,
        entity
    ):

        path = self._file(entity)

        if not path.exists():

            return {}

        if path.stat().st_size == 0:

            return {}

        try:

            with open(
                path,
                "r"
            ) as f:

                return json.load(f)

        except Exception as e:

            logger.error(
                f"Failed loading mapping "
                f"{path}"
            )

            logger.error(str(e))

            return {}

    # =====================================================
    # SAVE
    # =====================================================

    def save(
        self,
        entity,
        mappings
    ):

        path = self._file(entity)

        with open(
            path,
            "w"
        ) as f:

            json.dump(
                mappings,
                f,
                indent=2
            )

    # =====================================================
    # ADD
    # =====================================================

    def add(
        self,
        entity,
        tl_id,
        bs_id
    ):

        mappings = self.load(entity)

        mappings[str(tl_id)] = bs_id

        self.save(
            entity,
            mappings
        )

        logger.info(
            f"Mapped "
            f"{entity}: "
            f"{tl_id} -> {bs_id}"
        )

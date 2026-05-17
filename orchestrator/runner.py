from extractor.db.mysql import (
    MySQLExtractor
)

from orchestrator.migration import (
    MigrationOrchestrator
)

from utils.db_detector import (
    detect_mysql_variant
)

from utils.logger import (
    get_logger,
    milestone
)

from orchestrator.extraction import (
    ExtractionOrchestrator
)

from extractor.attachment.manifest import (
    AttachmentManifestBuilder
)

from utils.prefix_detector import (
    detect_prefix
)

from extractor.config.config import (
    ConfigExtractor
)

from extractor.config.zipper import (
    zip_configs
)

from extractor.attachment.fs import (
    FilesystemAttachmentExtractor
)

from extractor.attachment.zipper import (
    zip_attachments
)

from utils.prompts import (
    collect_db_details
)

from utils.paths import (
    resolve_config_path
)

logger = get_logger(__name__)


def run():

    milestone(logger, "Migration Started")

    # =====================================================
    # USER INPUT
    # =====================================================

    db_config = collect_db_details()

    # =====================================================
    # DB CONNECTION
    # =====================================================

    extractor = MySQLExtractor(db_config)

    connection = extractor.connect()

    # =====================================================
    # DB DISCOVERY
    # =====================================================

    db_info = detect_mysql_variant(
        connection
    )

    prefix = detect_prefix(
        connection
    )

    db_config["table_prefix"] = prefix

    milestone(logger, "Discovery Summary")

    logger.info(
        f"DB Type: {db_info['type']}"
    )

    logger.info(
        f"DB Version: {db_info['version']}"
    )

    logger.info(
        f"Table Prefix: "
        f"{prefix or '[none]'}"
    )

    # =====================================================
    # CONFIG EXTRACTION
    # =====================================================

    resolved_config = resolve_config_path(
        db_config["config_path"]
    )

    config_files = [resolved_config]

    logger.info(
        f"Using config file: "
        f"{resolved_config}"
    )

    config_extractor = ConfigExtractor()

    config_result = config_extractor.extract(
        config_files
    )

    config_zip = zip_configs()

    logger.info(
        f"Config archive created: "
        f"{config_zip}"
    )

    # =====================================================
    # ATTACHMENT EXTRACTION
    # =====================================================

    upload_area = db_config["upload_area"]

    logger.info(
        f"Using upload area: "
        f"{upload_area}"
    )

    fs_extractor = (
        FilesystemAttachmentExtractor()
    )

    fs_extractor.extract(
        upload_area
    )

    # =====================================================
    # ATTACHMENT MANIFEST
    # =====================================================

    manifest_builder = (
        AttachmentManifestBuilder(
            connection,
            prefix
        )
    )

    attachment_manifest = (
        manifest_builder.build()
    )

    logger.info(
        f"Attachment manifest created: "
        f"{attachment_manifest}"
    )

    # =====================================================
    # ATTACHMENT ZIP
    # =====================================================

    attachment_zip = (
        zip_attachments()
    )

    logger.info(
        f"Attachment archive created: "
        f"{attachment_zip}"
    )

    # =====================================================
    # DATABASE EXTRACTION
    # =====================================================

    milestone(
        logger,
        "Database Extraction"
    )

    extractor.table_prefix = prefix

    db_result = extractor.run()

    logger.info(
        f"Database backup completed: "
        f"{db_result['backup_dir']}"
    )

    # =====================================================
    # CANONICAL EXPORTS
    # =====================================================

    entity_extractor = (
        ExtractionOrchestrator(
            extractor,
            connection,
            prefix
        )
    )

    entity_extractor.run()

    # =====================================================
    # BROWSERSTACK IMPORT
    # =====================================================

    migration = (
        MigrationOrchestrator(
            db_config["bs_username"],
            db_config["bs_access_key"]
        )
    )

    migration.run()

    # =====================================================
    # FINAL SUMMARY
    # =====================================================

    milestone(logger, "Migration Completed")

    logger.info(
        "Artifacts generated under output/"
    )

    logger.info(
        "Generated artifacts:"
    )

    logger.info(
        f"- Config ZIP: {config_zip}"
    )

    logger.info(
        f"- Attachment ZIP: "
        f"{attachment_zip}"
    )

    logger.info(
        f"- Attachment Manifest: "
        f"{attachment_manifest}"
    )

    logger.info(
        f"- DB Backup: "
        f"{db_result['backup_dir']}"
    )

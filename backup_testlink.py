#!/usr/bin/env python3

"""
Enterprise-grade TestLink Backup Utility

Features:
- Works against on-prem TestLink servers
- Supports custom table prefixes
- Creates:
    1. Full database backup (.bak.sql.gz)
    2. Important-table individual SQL dumps
    3. Detailed logs
- Safe for large databases
    (100s projects / 1000s builds / 180k+ testcases)
- Streaming mysqldump (memory efficient)
- Compression enabled
- Validation checks
- Timestamped backups

Requirements:
    mysqldump
    gzip
    mysql client

Usage:
    python backup_testlink.py
"""

import os
import sys
import gzip
import shutil
import logging
import subprocess
from datetime import datetime
from pathlib import Path


# ============================================================
# CONFIG INPUT
# ============================================================

print("\n========== TestLink Backup Utility ==========\n")

DB_HOST = input("DB Host: ").strip()
DB_PORT = input("DB Port [3306]: ").strip() or "3306"
DB_NAME = input("Database Name: ").strip()
DB_USER = input("DB User: ").strip()
DB_PASSWORD = input("DB Password: ").strip()

TABLE_PREFIX = input(
    "Table Prefix [tl_]: "
).strip() or "tl_"

BACKUP_ROOT = input(
    "Backup Directory [./backups]: "
).strip() or "./backups"


# ============================================================
# DIRECTORY SETUP
# ============================================================

timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

backup_dir = Path(BACKUP_ROOT) / f"testlink_backup_{timestamp}"
full_backup_dir = backup_dir / "full"
important_tables_dir = backup_dir / "important_tables"
logs_dir = backup_dir / "logs"

full_backup_dir.mkdir(parents=True, exist_ok=True)
important_tables_dir.mkdir(parents=True, exist_ok=True)
logs_dir.mkdir(parents=True, exist_ok=True)

log_file = logs_dir / "backup.log"

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
    handlers=[
        logging.FileHandler(log_file),
        logging.StreamHandler(sys.stdout)
    ]
)

logging.info("Backup started")


# ============================================================
# IMPORTANT TABLES
# ============================================================

IMPORTANT_TABLES = [
    "assignment_status",
    "assignment_types",
    "attachments",
    "builds",
    "custom_fields",
    "db_version",
    "executions",
    "execution_bugs",
    "execution_tcsteps",
    "inventory",
    "issuetrackers",
    "keywords",
    "milestones",
    "platforms",
    "req_specs",
    "requirements",
    "roles",
    "tcsteps",
    "tcversions",
    "testplans",
    "testprojects",
    "testsuites",
    "transactions",
    "users",
    "user_group",
    "testplan_platforms",
    "testproject_issuetracker",
    "testproject_reqmgrsystem",
]

IMPORTANT_TABLES = [
    f"{TABLE_PREFIX}{table}"
    for table in IMPORTANT_TABLES
]


# ============================================================
# MYSQLDUMP BASE COMMAND
# ============================================================

MYSQLDUMP_BASE = [
    "mysqldump",
    f"-h{DB_HOST}",
    f"-P{DB_PORT}",
    f"-u{DB_USER}",
    f"--password={DB_PASSWORD}",
    "--single-transaction",
    "--quick",
    "--routines",
    "--triggers",
    "--events",
    "--hex-blob",
    "--default-character-set=utf8",
    DB_NAME
]


# ============================================================
# FULL DATABASE BACKUP
# ============================================================

try:
    logging.info("Starting FULL database backup")

    full_backup_file = (
        full_backup_dir /
        f"{DB_NAME}_FULL_{timestamp}.bak.sql.gz"
    )

    dump_process = subprocess.Popen(
        MYSQLDUMP_BASE,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE
    )

    with gzip.open(full_backup_file, "wb") as gz_file:
        shutil.copyfileobj(dump_process.stdout, gz_file)

    stderr = dump_process.stderr.read().decode()

    if dump_process.wait() != 0:
        logging.error("Full DB backup failed")
        logging.error(stderr)
        sys.exit(1)

    logging.info(
        f"Full database backup completed: {full_backup_file}"
    )

except Exception as e:
    logging.exception(f"Full backup failed: {e}")
    sys.exit(1)


# ============================================================
# IMPORTANT TABLE EXPORTS
# ============================================================

for table in IMPORTANT_TABLES:

    try:
        logging.info(f"Exporting table: {table}")

        table_backup_file = (
            important_tables_dir /
            f"{table}_{timestamp}.sql"
        )

        cmd = MYSQLDUMP_BASE + [table]

        with open(table_backup_file, "wb") as outfile:

            process = subprocess.Popen(
                cmd,
                stdout=outfile,
                stderr=subprocess.PIPE
            )

            stderr = process.stderr.read().decode()

            if process.wait() != 0:
                logging.error(
                    f"Failed exporting table: {table}"
                )
                logging.error(stderr)
                continue

        logging.info(
            f"Table export completed: {table}"
        )

    except Exception as e:
        logging.exception(
            f"Unexpected error exporting table {table}: {e}"
        )


# ============================================================
# VALIDATION
# ============================================================

logging.info("Running validation checks")

try:

    full_size = os.path.getsize(full_backup_file)

    if full_size <= 0:
        logging.error("Full backup file is empty")
    else:
        logging.info(
            f"Full backup size: {round(full_size / 1024 / 1024, 2)} MB"
        )

except Exception as e:
    logging.exception(f"Validation failed: {e}")


# ============================================================
# SUMMARY
# ============================================================

logging.info("========================================")
logging.info("Backup completed successfully")
logging.info(f"Backup location: {backup_dir}")
logging.info(f"Log file: {log_file}")
logging.info("========================================")

print("\nBackup completed successfully.\n")

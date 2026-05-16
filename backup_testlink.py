#!/usr/bin/env python3

import gzip
import logging
import os
import shutil
import subprocess
import sys
from datetime import datetime
from pathlib import Path
from shutil import which

# ============================================================
# DEFAULT CONFIG
# ============================================================

DEFAULT_DB_HOST = "127.0.0.1"
DEFAULT_DB_PORT = "3306"
DEFAULT_DB_NAME = "testlink"
DEFAULT_DB_USER = "testlink"
DEFAULT_DB_PASSWORD = "testlinkpass"

DEFAULT_TABLE_PREFIX = "tl_"

DEFAULT_BACKUP_ROOT = "./backups"

DEFAULT_AUTO_CREATE_BACKUP_USER = "y"

DEFAULT_BACKUP_USER = "backup_user"
DEFAULT_BACKUP_PASSWORD = "backup_pass"

# ============================================================
# CONFIG INPUT
# ============================================================

print("\n========== Enterprise TestLink Backup Utility ==========\n")

DB_HOST = (
    input(f"DB Host [{DEFAULT_DB_HOST}]: ").strip()
    or DEFAULT_DB_HOST
)

DB_PORT = (
    input(f"DB Port [{DEFAULT_DB_PORT}]: ").strip()
    or DEFAULT_DB_PORT
)

DB_NAME = (
    input(f"Database Name [{DEFAULT_DB_NAME}]: ").strip()
    or DEFAULT_DB_NAME
)

DB_USER = (
    input(f"Database User [{DEFAULT_DB_USER}]: ").strip()
    or DEFAULT_DB_USER
)

DB_PASSWORD = (
    input(f"Database Password [{DEFAULT_DB_PASSWORD}]: ").strip()
    or DEFAULT_DB_PASSWORD
)

TABLE_PREFIX = (
    input(f"Table Prefix [{DEFAULT_TABLE_PREFIX}]: ").strip()
    or DEFAULT_TABLE_PREFIX
)

BACKUP_ROOT = (
    input(f"Backup Directory [{DEFAULT_BACKUP_ROOT}]: ").strip()
    or DEFAULT_BACKUP_ROOT
)

AUTO_CREATE_BACKUP_USER = (
    input(
        f"Create backup_user automatically? "
        f"[{DEFAULT_AUTO_CREATE_BACKUP_USER}]: "
    ).strip().lower()
    or DEFAULT_AUTO_CREATE_BACKUP_USER
) == "y"

BACKUP_USER = DEFAULT_BACKUP_USER
BACKUP_PASS = DEFAULT_BACKUP_PASSWORD

if AUTO_CREATE_BACKUP_USER:

    BACKUP_USER = (
        input(
            f"Backup Username "
            f"[{DEFAULT_BACKUP_USER}]: "
        ).strip()
        or DEFAULT_BACKUP_USER
    )

    BACKUP_PASS = (
        input(
            f"Backup Password "
            f"[{DEFAULT_BACKUP_PASSWORD}]: "
        ).strip()
        or DEFAULT_BACKUP_PASSWORD
    )

# ============================================================
# FIND MYSQLDUMP + MYSQL CLIENT
# ============================================================

MYSQLDUMP_PATHS = [
    "mysqldump",
    "/opt/homebrew/opt/mysql-client/bin/mysqldump",
    "/usr/local/mysql/bin/mysqldump",
    "/usr/bin/mysqldump"
]

MYSQL_PATHS = [
    "mysql",
    "/opt/homebrew/opt/mysql-client/bin/mysql",
    "/usr/local/mysql/bin/mysql",
    "/usr/bin/mysql"
]

MYSQLDUMP = None
MYSQL = None

for path in MYSQLDUMP_PATHS:
    if which(path) or os.path.exists(path):
        MYSQLDUMP = path
        break

for path in MYSQL_PATHS:
    if which(path) or os.path.exists(path):
        MYSQL = path
        break

if not MYSQLDUMP:
    print("\nERROR: mysqldump not found.\n")
    print("Install using:")
    print("brew install mysql-client\n")
    sys.exit(1)

if not MYSQL:
    print("\nERROR: mysql client not found.\n")
    sys.exit(1)

print(f"\nUsing mysqldump: {MYSQLDUMP}")
print(f"Using mysql client: {MYSQL}\n")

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

logging.info("========================================")
logging.info("Backup process started")
logging.info(f"Database: {DB_NAME}")
logging.info(f"Host: {DB_HOST}:{DB_PORT}")
logging.info(f"Backup path: {backup_dir}")
logging.info("========================================")

# ============================================================
# OPTIONAL BACKUP USER CREATION
# ============================================================

if AUTO_CREATE_BACKUP_USER:

    logging.info("Attempting backup_user creation")

    sql = f"""
    CREATE USER IF NOT EXISTS '{BACKUP_USER}'@'%'
    IDENTIFIED BY '{BACKUP_PASS}';

    GRANT SELECT, SHOW VIEW, TRIGGER, LOCK TABLES
    ON {DB_NAME}.* TO '{BACKUP_USER}'@'%';

    FLUSH PRIVILEGES;
    """

    try:

        cmd = [
            MYSQL,
            f"-h{DB_HOST}",
            f"-P{DB_PORT}",
            f"-u{DB_USER}",
            f"--password={DB_PASSWORD}",
            "-e",
            sql
        ]

        result = subprocess.run(
            cmd,
            capture_output=True,
            text=True
        )

        if result.returncode == 0:
            logging.info(
                f"backup_user created/verified: {BACKUP_USER}"
            )
        else:
            logging.error(
                "backup_user creation failed"
            )
            logging.error(result.stderr)

    except Exception as e:
        logging.exception(
            f"backup_user creation exception: {e}"
        )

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
    "events",
    "execution_bugs",
    "execution_tcsteps",
    "executions",
    "inventory",
    "issuetrackers",
    "keywords",
    "milestones",
    "platforms",
    "req_coverage",
    "req_relations",
    "req_specs",
    "requirements",
    "rights",
    "risk_assignments",
    "roles",
    "tcsteps",
    "tcversions",
    "testcase_keywords",
    "testcase_relations",
    "testplan_platforms",
    "testplan_tcversions",
    "testplans",
    "testproject_issuetracker",
    "testproject_reqmgrsystem",
    "testprojects",
    "testsuites",
    "transactions",
    "user_assignments",
    "user_group",
    "user_testplan_roles",
    "user_testproject_roles",
    "users"
]

IMPORTANT_TABLES = [
    f"{TABLE_PREFIX}{table}"
    for table in IMPORTANT_TABLES
]

# ============================================================
# MYSQLDUMP BASE CONFIG
# ============================================================

MYSQLDUMP_BASE = [
    MYSQLDUMP,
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
    "--skip-lock-tables",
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
        shutil.copyfileobj(
            dump_process.stdout,
            gz_file
        )

    stderr = dump_process.stderr.read().decode()

    if dump_process.wait() != 0:
        logging.error(stderr)
        sys.exit(1)

    logging.info(
        f"FULL backup completed successfully"
    )

    logging.info(
        f"Backup file: {full_backup_file}"
    )

except Exception as e:

    logging.exception(
        f"FULL backup failed: {e}"
    )

    sys.exit(1)

# ============================================================
# IMPORTANT TABLE EXPORTS
# ============================================================

for table in IMPORTANT_TABLES:

    try:

        logging.info(
            f"Exporting table: {table}"
        )

        table_file = (
            important_tables_dir /
            f"{table}_{timestamp}.sql"
        )

        cmd = MYSQLDUMP_BASE + [table]

        with open(table_file, "wb") as outfile:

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
            f"Completed table export: {table}"
        )

    except Exception as e:

        logging.exception(
            f"Exception exporting {table}: {e}"
        )

# ============================================================
# VALIDATION
# ============================================================

logging.info("Running backup validation")

try:

    full_size = os.path.getsize(
        full_backup_file
    )

    if full_size <= 0:

        logging.error(
            "Backup validation failed: file empty"
        )

    else:

        logging.info(
            f"Backup size: "
            f"{round(full_size / 1024 / 1024, 2)} MB"
        )

except Exception as e:

    logging.exception(
        f"Validation exception: {e}"
    )

# ============================================================
# SUMMARY
# ============================================================

logging.info("========================================")
logging.info("Backup completed successfully")
logging.info(f"Backup location: {backup_dir}")
logging.info(f"Logs: {log_file}")
logging.info("========================================")

print("\nBackup completed successfully.\n")

import gzip
import os
import shutil
import subprocess
from datetime import datetime
from pathlib import Path
from shutil import which

import pymysql

from utils.logger import get_logger, milestone

logger = get_logger(__name__)


class MySQLExtractor:

    IMPORTANT_TABLES = [
        "assignment_status",
        "assignment_types",
        "attachments",
        "builds",
        "cfield_build_design_values",
        "cfield_design_values",
        "cfield_execution_values",
        "cfield_node_types",
        "cfield_testplan_design_values",
        "cfield_testprojects",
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
        "node_types",
        "nodes_hierarchy",
        "object_keywords",
        "platforms",
        "req_coverage",
        "req_relations",
        "req_revisions",
        "req_specs",
        "req_specs_revisions",
        "req_versions",
        "reqmgrsystems",
        "requirements",
        "rights",
        "risk_assignments",
        "role_rights",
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
        "text_templates",
        "transactions",
        "user_assignments",
        "user_group",
        "user_group_assign",
        "user_testplan_roles",
        "user_testproject_roles",
        "users"
    ]

    def __init__(self, config):

        self.host = config["host"]
        self.port = config["port"]
        self.database = config["database"]
        self.username = config["username"]
        self.password = config["password"]

        self.table_prefix = config.get(
            "table_prefix",
            ""
        )

        self.output_dir = Path(
            config.get("output_dir", "output")
        )

        self.timestamp = datetime.now().strftime(
            "%Y%m%d_%H%M%S"
        )

        self.backup_dir = (
            self.output_dir /
            f"db_backup_{self.timestamp}"
        )

        self.full_backup_dir = (
            self.backup_dir / "full"
        )

        self.important_tables_dir = (
            self.backup_dir / "important_tables"
        )

        self.full_backup_dir.mkdir(
            parents=True,
            exist_ok=True
        )

        self.important_tables_dir.mkdir(
            parents=True,
            exist_ok=True
        )

        self.mysql = self._find_mysql()

        self.mysqldump = self._find_mysqldump()

    def connect(self):

        milestone(logger, "Connecting to MySQL")

        try:

            connection = pymysql.connect(
                host=self.host,
                port=int(self.port),
                user=self.username,
                password=self.password,
                database=self.database,
                cursorclass=pymysql.cursors.DictCursor
            )

            logger.info(
                "MySQL connection established"
            )

            return connection

        except Exception as e:

            logger.exception(e)

            raise

    def _find_mysql(self):

        paths = [
            "mysql",
            "/opt/homebrew/opt/mysql-client/bin/mysql",
        ]

        for path in paths:

            if which(path) or os.path.exists(path):
                return path

        raise Exception("mysql client not found")

    def _find_mysqldump(self):

        paths = [
            "mysqldump",
            "/opt/homebrew/opt/mysql-client/bin/mysqldump",
        ]

        for path in paths:

            if which(path) or os.path.exists(path):
                return path

        raise Exception("mysqldump not found")

    def _mysqldump_base(self):

        return [
            self.mysqldump,
            f"-h{self.host}",
            f"-P{self.port}",
            f"-u{self.username}",
            f"--password={self.password}",
            "--single-transaction",
            "--quick",
            "--routines",
            "--triggers",
            "--events",
            "--hex-blob",
            "--default-character-set=utf8",
            "--skip-lock-tables",
            self.database
        ]

    def dump_full_database(self):

        milestone(logger, "Starting full DB dump")

        full_backup_file = (
            self.full_backup_dir /
            f"{self.database}.sql.gz"
        )

        dump_process = subprocess.Popen(
            self._mysqldump_base(),
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE
        )

        with gzip.open(
            full_backup_file,
            "wb"
        ) as gz_file:

            shutil.copyfileobj(
                dump_process.stdout,
                gz_file
            )

        stderr = dump_process.stderr.read().decode()

        if dump_process.wait() != 0:

            logger.error(stderr)

            raise Exception("dump failed")

        logger.info(
            f"full dump completed: "
            f"{full_backup_file}"
        )

        return full_backup_file

    def export_important_tables(self):

        milestone(
            logger,
            "Exporting important tables"
        )

        for table in self.IMPORTANT_TABLES:

            actual_table = (
                f"{self.table_prefix}{table}"
            )

            logger.info(
                f"Exporting {actual_table}"
            )

            table_file = (
                self.important_tables_dir /
                f"{actual_table}.sql"
            )

            cmd = (
                self._mysqldump_base() +
                [actual_table]
            )

            with open(table_file, "wb") as outfile:

                process = subprocess.Popen(
                    cmd,
                    stdout=outfile,
                    stderr=subprocess.PIPE
                )

                stderr = (
                    process.stderr
                    .read()
                    .decode()
                )

                if process.wait() != 0:

                    logger.warning(stderr)

                    continue

            logger.info(
                f"Completed {actual_table}"
            )

    def validate_backup(self, backup_file):

        milestone(logger, "Validating backup")

        size = os.path.getsize(backup_file)

        logger.info(
            f"Backup Size: "
            f"{round(size / 1024 / 1024, 2)} MB"
        )

    def run(self):

        milestone(
            logger,
            "MySQL extraction started"
        )

        full_backup = self.dump_full_database()

        self.export_important_tables()

        self.validate_backup(full_backup)

        milestone(
            logger,
            "MySQL extraction completed"
        )

        return {
            "full_backup": str(full_backup),
            "backup_dir": str(self.backup_dir)
        }

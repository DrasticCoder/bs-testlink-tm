import logging
import sys
from pathlib import Path
from datetime import datetime

LOG_DIR = Path("logs")
LOG_DIR.mkdir(exist_ok=True)

timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

LOG_FILE = LOG_DIR / f"migration_{timestamp}.log"


class CustomFormatter(logging.Formatter):

    FORMATS = {
        logging.DEBUG:
            "[DEBUG] %(asctime)s - %(message)s",

        logging.INFO:
            "[INFO] %(asctime)s - %(message)s",

        logging.WARNING:
            "[WARN] %(asctime)s - %(message)s",

        logging.ERROR:
            "[ERROR] %(asctime)s - %(message)s",

        logging.CRITICAL:
            "[CRITICAL] %(asctime)s - %(message)s",
    }

    def format(self, record):

        log_fmt = self.FORMATS.get(record.levelno)

        formatter = logging.Formatter(log_fmt)

        return formatter.format(record)


def get_logger(name: str):

    logger = logging.getLogger(name)

    logger.setLevel(logging.DEBUG)

    if logger.handlers:
        return logger

    console_handler = logging.StreamHandler(sys.stdout)
    console_handler.setFormatter(CustomFormatter())

    file_handler = logging.FileHandler(LOG_FILE)
    file_handler.setFormatter(CustomFormatter())

    logger.addHandler(console_handler)
    logger.addHandler(file_handler)

    return logger


def milestone(logger, message):

    logger.info("=" * 60)
    logger.info(f"[MILESTONE] {message}")
    logger.info("=" * 60)

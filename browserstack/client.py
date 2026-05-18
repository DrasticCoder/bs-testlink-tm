import requests

from utils.logger import (
    get_logger
)

logger = get_logger(__name__)


class BrowserStackClient:

    BASE_URL = (
        "https://test-management.browserstack.com/api/v2"
    )

    def __init__(
        self,
        username,
        access_key
    ):

        self.session = requests.Session()

        self.session.auth = (
            username,
            access_key
        )

        self.session.headers.update({
            "Content-Type":
                "application/json"
        })

    # =====================================================
    # GET
    # =====================================================

    def get(
        self,
        endpoint
    ):

        url = (
            f"{self.BASE_URL}/"
            f"{endpoint}"
        )

        response = self.session.get(url)

        self._validate(response)

        return response.json()

    # =====================================================
    # POST
    # =====================================================

    def post(
        self,
        endpoint,
        payload,
        ignore_conflict=False
    ):

        url = (
            f"{self.BASE_URL}/"
            f"{endpoint}"
        )

        logger.info(f"POST {url}")

        logger.info(
            f"Payload: {payload}"
        )

        response = self.session.post(
            url,
            json=payload
        )

        logger.info(
            f"Status: "
            f"{response.status_code}"
        )

        logger.info(
            f"Response: "
            f"{response.text}"
        )

        # ==========================================
        # ALLOW CONFLICTS
        # ==========================================

        if (
            ignore_conflict
            and response.status_code in [400, 409]
        ):

            return {}

        self._validate(response)

        return response.json()

    # =====================================================
    # FILE UPLOAD
    # =====================================================

    def upload_file(
        self,
        endpoint,
        files,
        data=None
    ):

        url = (
            f"{self.BASE_URL}/"
            f"{endpoint}"
        )

        logger.info(f"POST {url}")

        content_type = self.session.headers.pop(
            "Content-Type",
            None
        )

        try:

            response = self.session.post(
                url,
                files=files,
                data=data or None
            )

        finally:

            if content_type is not None:

                self.session.headers[
                    "Content-Type"
                ] = content_type

        logger.info(
            f"Status: "
            f"{response.status_code}"
        )

        logger.info(
            f"Response: "
            f"{response.text}"
        )

        self._validate(response)

        return response.json()

    # =====================================================
    # VALIDATION
    # =====================================================

    def _validate(
        self,
        response
    ):

        if response.status_code >= 400:

            logger.error(
                response.text
            )

            raise Exception(
                f"BrowserStack API error: "
                f"{response.status_code}"
            )

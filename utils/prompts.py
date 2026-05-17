def collect_db_details():

    return {
        # ==========================================
        # BROWSERSTACK
        # ==========================================

        "bs_username":
            input(
                "BrowserStack Username: "
            ).strip(),

        "bs_access_key":
            input(
                "BrowserStack Access Key: "
            ).strip(),

        # ==========================================
        # DB
        # ==========================================

        "host":
            input(
                "DB Host [127.0.0.1]: "
            ).strip()
            or "127.0.0.1",

        "port":
            input(
                "DB Port [3306]: "
            ).strip()
            or "3306",

        "database":
            input(
                "Database Name [testlink]: "
            ).strip()
            or "testlink",

        "username":
            input(
                "DB User [testlink]: "
            ).strip()
            or "testlink",

        "password":
            input(
                "DB Password [testlinkpass]: "
            ).strip()
            or "testlinkpass",

        # ==========================================
        # CONFIG
        # ==========================================

        "config_path":
            input(
                "Config File Path "
                "[docker://testlink:/var/www/html/testlink/config_db.inc.php]: "
            ).strip()
            or "docker://testlink:/var/www/html/testlink/config_db.inc.php",

        # ==========================================
        # ATTACHMENTS
        # ==========================================

        "upload_area":
            input(
                "Upload Area Path "
                "[docker://testlink:/var/testlink/upload_area]: "
            ).strip()
            or "docker://testlink:/var/testlink/upload_area",

        # ==========================================
        # OUTPUT
        # ==========================================

        "output_dir":
            "output"
    }

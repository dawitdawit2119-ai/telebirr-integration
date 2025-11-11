import os
import time
import json
import boto3
from botocore.exceptions import NoCredentialsError, ClientError


def get_secrets():
    secret_name = os.environ.get("TELEBIRR_SECRETS")
    if not secret_name:
        return {}

    # Determine effective region; sanitize empty env vars to avoid invalid endpoints
    region_env = os.environ.get("AWS_REGION") or os.environ.get("AWS_DEFAULT_REGION")
    if region_env is not None and not region_env.strip():
        os.environ.pop("AWS_REGION", None)
        os.environ.pop("AWS_DEFAULT_REGION", None)
        region_env = None

    session = boto3.session.Session()
    effective_region = region_env or session.region_name or "us-east-1"
    client = session.client(service_name="secretsmanager", region_name=effective_region)

    # Retry briefly to handle IMDS/role readiness on boot
    last_err = None
    for attempt in range(1, 6):
        try:
            resp = client.get_secret_value(SecretId=secret_name)
            if "SecretString" in resp:
                return json.loads(resp["SecretString"])
            return {}
        except (NoCredentialsError, ClientError) as e:
            last_err = e
            time.sleep(min(2 ** attempt, 8))
            continue
        except Exception as e:
            last_err = e
            time.sleep(min(2 ** attempt, 8))
            continue
    if last_err:
        raise last_err
    return {}


secrets = get_secrets()

TELEBIRR_FABRIC_APP_ID = secrets.get("TELEBIRR_FABRIC_APP_ID")
TELEBIRR_APP_SECRET = secrets.get("TELEBIRR_APP_SECRET")
TELEBIRR_MERCHANT_APP_ID = secrets.get("TELEBIRR_MERCHANT_APP_ID")
TELEBIRR_SHORT_CODE = secrets.get("TELEBIRR_SHORT_CODE")
TELEBIRR_PRIV_KEY = secrets.get("TELEBIRR_PRIV_KEY")
TELEBIRR_API_URL = secrets.get("TELEBIRR_API_URL")
TELEBIRR_WEB_URL = secrets.get("TELEBIRR_WEB_URL")
NOTIFY_URL = secrets.get("NOTIFY_URL")
DB_HOST = secrets.get("DB_HOST")
DB_PORT = secrets.get("DB_PORT")
DB_USER = secrets.get("DB_USER")
DB_PASSWORD = secrets.get("DB_PASSWORD")
DB_NAME = secrets.get("DB_NAME")
SQS_QUEUE_URL = secrets.get("JOB_QUEUE_URL")
AWS_REGION    = secrets.get("AWS_REGION")

import os
import boto3
import json


def get_secrets():
    secret_name = os.environ.get("TELEBIRR_SECRETS")
    if not secret_name:
        return {}

    region_name = os.environ.get("AWS_REGION", "us-east-1")
    session = boto3.session.Session()
    client = session.client(service_name="secretsmanager", region_name=region_name)

    try:
        get_secret_value_response = client.get_secret_value(SecretId=secret_name)
    except Exception as e:
        # For a production environment, you might want to handle this exception more gracefully
        raise e
    else:
        if "SecretString" in get_secret_value_response:
            secret = get_secret_value_response["SecretString"]
            return json.loads(secret)
        else:
            # Handle binary secret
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

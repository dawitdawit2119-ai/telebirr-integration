import logging
import os

import watchtower
from fastapi import Request
import boto3


def setup_logging(log_level=logging.INFO):
    logging.basicConfig(level=log_level)
    logger = logging.getLogger(__name__)
    log_group = os.environ.get("CLOUDWATCH_LOG_GROUP", "telebirr-client-lg")
    log_stream = os.environ.get("CLOUDWATCH_LOG_STREAM", "app")

    # Resolve region robustly: sanitize empty envs, prefer envs, then session, then sane default
    region_env = os.environ.get("AWS_REGION") or os.environ.get("AWS_DEFAULT_REGION")
    if region_env is not None and not region_env.strip():
        # Avoid botocore picking up empty region and forming invalid endpoints
        os.environ.pop("AWS_REGION", None)
        os.environ.pop("AWS_DEFAULT_REGION", None)
        region_env = None
    session = boto3.session.Session()
    effective_region = region_env or session.region_name or "us-east-1"

    handler = watchtower.CloudWatchLogHandler(
        boto3_client=session.client("logs", region_name=effective_region),
        log_group_name=log_group,
        log_stream_name=log_stream,
        send_interval=30,
        create_log_group=False,
        create_log_stream=True,
    )

    logger.addHandler(handler)
    logger.addHandler(logging.StreamHandler())

    def log_request(request: Request):
        logger.info(f"{request.method} {request.url} {request.client.host}")

    return log_request

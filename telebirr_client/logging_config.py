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

    # Resolve region robustly: prefer envs, fall back to default session region.
    region_env = os.environ.get("AWS_REGION", "us-east-1")
    session = boto3.session.Session()
    client_kwargs = {}
    client_kwargs["region_name"] = region_env

    handler = watchtower.CloudWatchLogHandler(
        boto3_client=session.client("logs", **client_kwargs),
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

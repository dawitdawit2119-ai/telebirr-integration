import logging
import os

import watchtower
from fastapi import Request
import boto3


def setup_logging(log_level=logging.INFO):
    root_logger = logging.getLogger()
    root_logger.setLevel(log_level)
    if not root_logger.handlers or not any(
        isinstance(existing, logging.StreamHandler) for existing in root_logger.handlers
    ):
        # Ensure stdout logging still works even when handlers existed before
        stream_handler = logging.StreamHandler()
        stream_handler.setLevel(log_level)
        root_logger.addHandler(stream_handler)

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

    handler = next(
        (
            existing
            for existing in root_logger.handlers
            if isinstance(existing, watchtower.CloudWatchLogHandler)
        ),
        None,
    )
    if not handler:
        handler = watchtower.CloudWatchLogHandler(
            boto3_client=session.client("logs", region_name=effective_region),
            log_group_name=log_group,
            log_stream_name=log_stream,
            send_interval=30,
            create_log_group=False,
            create_log_stream=True,
        )
        root_logger.addHandler(handler)
    handler.setLevel(log_level)

    for logger_name in ("uvicorn", "uvicorn.error", "uvicorn.access"):
        uvicorn_logger = logging.getLogger(logger_name)
        uvicorn_logger.handlers.clear()
        uvicorn_logger.setLevel(log_level)
        uvicorn_logger.propagate = True

    def log_request(request: Request):
        root_logger.info(f"{request.method} {request.url} {request.client.host}")

    return log_request

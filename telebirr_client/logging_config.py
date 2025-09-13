
import logging
import os

import watchtower
from fastapi import Request


def setup_logging(log_level=logging.INFO):
    logging.basicConfig(level=log_level)
    logger = logging.getLogger(__name__)
    log_group = os.environ.get("CLOUDWATCH_LOG_GROUP", "telebirr-client")
    log_stream = os.environ.get("CLOUDWATCH_LOG_STREAM", "app")
    handler = watchtower.CloudWatchLogHandler(
        log_group_name=log_group,
        log_stream_name=log_stream,
        send_interval=30,
        create_log_group=False,
        create_log_stream=False,
    )

    logger.addHandler(handler)
    logger.addHandler(logging.StreamHandler())

    def log_request(request: Request):
        logger.info(f"{request.method} {request.url} {request.client.host}")

    return log_request

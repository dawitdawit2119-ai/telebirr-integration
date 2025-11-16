import os
import json
import logging
import boto3
from botocore.exceptions import ClientError
from . import config

logger = logging.getLogger(__name__)
SQS_QUEUE_URL = config.SQS_QUEUE_URL

_sqs_client: boto3.client = None


def get_sqs_client() -> boto3.client:
    global _sqs_client
    if _sqs_client is None:
        # Read region directly from environment
        aws_region = os.environ.get("AWS_REGION") or os.environ.get("AWS_DEFAULT_REGION")
        logger.info(f"AWS_REGION at runtime: {aws_region}")
        # Explicitly pass region to boto3 client
        _sqs_client = boto3.client(
            "sqs",
            region_name=aws_region
        )
        logger.info("SQS client initialized with explicit AWS region from environment")
    return _sqs_client


def publish_job(job_type: str, payload: dict) -> None:
    sqs_client = get_sqs_client()
    body = json.dumps({"job_type": job_type, "payload": payload})

    try:
        sqs_client.send_message(QueueUrl=SQS_QUEUE_URL, MessageBody=body)
        logger.info(f"Published job '{job_type}' to SQS")
    except ClientError as e:
        logger.error(f"Failed to publish job '{job_type}' to SQS: {e}")
    except Exception as e:
        logger.error(f"Unexpected error publishing job '{job_type}' to SQS: {e}")

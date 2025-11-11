import logging
from uuid import UUID

from fastapi import FastAPI, Request
from pydantic import BaseModel

from . import database
from .client import TelebirrClient
from .logging_config import setup_logging
from .sqs_helper import publish_job

logger = logging.getLogger(__name__)

app = FastAPI()

log_request = setup_logging()


@app.middleware("http")
async def log_middleware(request: Request, call_next):
    log_request(request)
    response = await call_next(request)
    return response


class PaymentRequest(BaseModel):
    shipment_id: UUID
    title: str
    amount: str


@app.post("/payment")
async def create_payment(payment_request: PaymentRequest):
    try:
        logger.info(f"Creating payment for shipment {payment_request.shipment_id}")
        client = TelebirrClient()
        payment_url = await client.create_order(
            payment_request.title,
            payment_request.amount,
            payment_request.shipment_id,
        )
        logger.info(f"Payment url created for shipment {payment_request.shipment_id}")
        return {"paymentUrl": payment_url}
    except Exception as e:
        logger.error(
            f"Error creating payment for shipment {payment_request.shipment_id}: {e}"
        )
        return {"error": "Could not create payment"}


class TelebirrCallbackData(BaseModel):
    notify_url: str
    appid: str
    notify_time: str
    merch_code: str
    merch_order_id: str
    payment_order_id: str
    total_amount: str
    transId: str
    trans_currency: str
    trade_status: str
    trans_end_time: str
    sign: str
    sign_type: str

    class Config:
        extra = "allow"


@app.post("/callback")
async def callback(data: TelebirrCallbackData):
    try:
        logger.info(f"Received callback for merch_order_id {data.merch_order_id}")
        transaction = database.update_transaction(
            merch_order_id=data.merch_order_id,
            payment_order_id=data.payment_order_id,
            trade_status=data.trade_status,
            trans_id=data.transId,
            notify_time=data.notify_time,
            trade_end_time=data.trans_end_time,
            app_id=data.appid,
            merch_code=data.merch_code,
        )
        if transaction and data.trade_status.lower() == "completed":
            shipment_updated = database.mark_shipment_as_paid(
                shipment_id=transaction.shipment_id,
            )
            if not shipment_updated:
                logger.warning(
                    f"Failed to mark shipment {transaction.shipment_id} as paid"
               )
            #Enqueue job to SQS to trigger shipment dispatch
            publish_job(
                job_type="dispatch_shipment",
                payload={"shipment_id": str(transaction.shipment_id)}
            )
        logger.info(f"Callback processed for merch_order_id {data.merch_order_id}")
        return {"status": "ok"}
    except Exception as e:
        logger.error(
            f"Error processing callback for merch_order_id {data.merch_order_id}: {e}"
        )
        return {"error": "Could not process callback"}


@app.get("/healthcheck")
def root() -> dict[str, str]:
    return {"message": "Hello World"}


@app.get("/")
def root() -> dict[str, str]:
    return {"message": "Hello World"}

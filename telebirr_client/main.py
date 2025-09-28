from fastapi import FastAPI, Request
from pydantic import BaseModel

from .client import TelebirrClient
from .logging_config import setup_logging
from uuid import UUID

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
def create_payment(payment_request: PaymentRequest):
    client = TelebirrClient()
    payment_url = client.create_order(
        payment_request.title,
        payment_request.amount,
        payment_request.shipment_id,
    )
    return {"paymentUrl": payment_url}


class TelebirrCallbackData(BaseModel):
    notify_url: str
    appid: str
    notify_time: str
    merch_code: str
    merch_order_id: str
    payment_order_id: str
    total_amount: str
    trans_id: str
    trans_currency: str
    trade_status: str
    trans_end_time: str
    sign: str
    sign_type: str

    class Config:
        extra = "forbid"


@app.post("/callback")
async def callback(data: TelebirrCallbackData):
    print(data)
    return {"status": "ok"}


@app.get("/healthcheck")
def root() -> dict[str, str]:
    return {"message": "Hello World"}

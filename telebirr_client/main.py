from fastapi import FastAPI, Request
from pydantic import BaseModel

from .client import TelebirrClient
from .logging_config import setup_logging

app = FastAPI()

log_request = setup_logging()


@app.middleware("http")
async def log_middleware(request: Request, call_next):
    log_request(request)
    response = await call_next(request)
    return response


class PaymentRequest(BaseModel):
    title: str
    amount: str


@app.post("/payment")
def create_payment(payment_request: PaymentRequest):
    client = TelebirrClient()
    payment_url = client.create_order(payment_request.title, payment_request.amount)
    return {"paymentUrl": payment_url}


@app.post("/telebirr/callback")
async def telebirr_callback(request: Request):
    data = await request.json()
    # Here you can process the data from telebirr
    # and relay it to your existing backend.
    return {"status": "ok"}


@app.get("/healthcheck")
def root() -> dict[str, str]:
    return {"message": "Hello World"}

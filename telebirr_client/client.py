import json
import logging
import secrets
import string
import time
from base64 import b64decode, b64encode
from typing import Any
from uuid import UUID

import httpx
from Crypto.Hash import SHA256
from Crypto.PublicKey import RSA
from Crypto.Signature import pss

from . import config
from telebirr_client.database import insert_transaction

logger = logging.getLogger(__name__)

SIGN_TYPE = "SHA256WithRSA"
TRADE_TYPE = "WebCheckout"


def sign_req(request: dict[str, str]) -> str:
    exclude_fields = [
        "sign",
        "sign_type",
        "header",
        "refund_info",
        "openType",
        "raw_request",
    ]
    join = []
    for key in request:
        if key in exclude_fields:
            continue
        if key == "biz_content":
            biz_content = request["biz_content"]
            for k in biz_content:
                join.append(k + "=" + biz_content[k])  # type: ignore[index]
        else:
            join.append(key + "=" + request[key])
    join.sort()
    separator = "&"
    input_string = str(separator.join(join))
    return sign_with_rsa(input_string, config.TELEBIRR_PRIV_KEY, SIGN_TYPE)


def sign_with_rsa(data: str, key: str, sign_type: str = SIGN_TYPE) -> str:
    if sign_type == SIGN_TYPE:
        key_bytes = b64decode(key.encode("utf-8"))
        digest = SHA256.new()
        digest.update(data.encode("utf-8"))
        signer = pss.new(RSA.importKey(key_bytes))
        signature = signer.sign(digest)
        return b64encode(signature).decode("utf-8")
    else:
        return "Only allowed to the type SHA256withRSA hash"


def create_nonce_str() -> str:
    alphabet = string.ascii_letters + string.digits
    return "".join(secrets.choice(alphabet) for _ in range(32))


def create_merchant_order_id() -> str:
    return str(int(time.time()))


def create_timestamp() -> str:
    return str(int(time.time()))


class TelebirrClient:
    def __init__(self) -> None:
        self.fabric_app_id = config.TELEBIRR_FABRIC_APP_ID
        self.app_secret = config.TELEBIRR_APP_SECRET
        self.merchant_app_id = config.TELEBIRR_MERCHANT_APP_ID
        self.merchant_code = config.TELEBIRR_SHORT_CODE
        self.base_url = config.TELEBIRR_API_URL
        self.notify_path = config.NOTIFY_URL
        self.web_url = config.TELEBIRR_WEB_URL
        self._client = httpx.AsyncClient(
            transport=httpx.AsyncHTTPTransport(verify=False)
        )
        logger.info(f"Telebirr client initialized with notify url: {self.notify_path}")

    async def apply_fabric_token(self) -> Any:
        headers = {"Content-Type": "application/json", "X-APP-Key": self.fabric_app_id}
        payload = {"appSecret": self.app_secret}
        data = json.dumps(payload)
        try:
            logger.info("Requesting fabric token from telebirr...")
            fabric_token_res = await self._client.post(
                url=self.base_url + "/payment/v1/token",
                headers=headers,
                data=data,  # type: ignore[arg-type]
            )
            fabric_token_res.raise_for_status()
            token = fabric_token_res.json()["token"]
            logger.info("Successfully requested fabric token from telebirr.")
            return token
        except httpx.HTTPError as e:
            logger.error(f"Error getting fabric token from telebirr: {e}")
            return None
        except Exception as e:
            logger.error(f"An unexpected error occurred: {e}")
            return None

    async def create_order(self, title: str, amount: str, shipment_id: UUID) -> str:
        fabric_token = await self.apply_fabric_token()
        if not fabric_token:
            return ""

        create_order_result = await self.request_create_order(
            fabric_token,
            title=title,
            amount=amount,
        )

        prepay_id = create_order_result["biz_content"]["prepay_id"]
        merch_order_id = create_order_result["biz_content"]["merch_order_id"]
        insert_transaction(
            prepay_id=prepay_id,
            merch_order_id=merch_order_id,
            shipment_id=str(shipment_id),
            total_amount=amount,
            merch_code=self.merchant_code,
            app_id=self.merchant_app_id,
            trans_currency="ETB",
            trade_type=TRADE_TYPE,
        )

        raw_request = self.create_raw_request(prepay_id)

        return raw_request

    async def request_create_order(
        self, fabric_token: str, title: str, amount: str
    ) -> Any:
        headers = {
            "Content-Type": "application/json",
            "X-APP-Key": self.fabric_app_id,
            "Authorization": fabric_token,
        }
        payload = self.create_request_object(title, amount)

        logger.info("Requesting to create order from telebirr...")
        server_output = await self._client.post(
            url=self.base_url + "/payment/v1/merchant/preOrder",
            headers=headers,
            data=payload,  # type: ignore[arg-type]
        )
        print("server_output", server_output)
        print("server_output text", server_output.text)
        server_output.raise_for_status()
        logger.info("Successfully requested to create order from telebirr.")

        return server_output.json()

    def create_request_object(
        self,
        title: str,
        amount: str,
    ) -> str:
        req: dict[str, Any] = {
            "timestamp": create_timestamp(),
            "nonce_str": create_nonce_str(),
            "method": "payment.preorder",
            "version": "1.0",
        }

        biz = {
            "notify_url": self.notify_path,
            "business_type": "TransferToOtherOrg",
            "trade_type": TRADE_TYPE,
            "appid": self.merchant_app_id,
            "merch_code": self.merchant_code,
            "merch_order_id": create_merchant_order_id(),
            "title": title,
            "total_amount": amount,
            "trans_currency": "ETB",
            "timeout_express": "120m",
            "payee_identifier": self.merchant_code,
            "payee_identifier_type": "04",
            "payee_type": "5000",
        }

        req["biz_content"] = biz
        req["sign_type"] = SIGN_TYPE
        req["sign"] = sign_req(req)

        return json.dumps(req)

    def create_raw_request(self, prepay_id: str) -> str:
        maps = {
            "appid": self.merchant_app_id,
            "merch_code": self.merchant_code,
            "nonce_str": create_nonce_str(),
            "prepay_id": prepay_id,
            "timestamp": create_timestamp(),
            "sign_type": SIGN_TYPE,
        }
        raw_request = ""
        for key in maps:
            value = maps[key]
            raw_request = raw_request + key + "=" + value + "&"

        raw_request = raw_request + "sign=" + sign_req(maps)
        raw_request = (
            raw_request
            + f"&version=1.0&trade_type={TRADE_TYPE}&use_notice_key=false&language=en"
        )

        return self.web_url + raw_request

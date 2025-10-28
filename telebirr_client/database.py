from __future__ import annotations

import logging
from datetime import date
from datetime import datetime
from datetime import timezone
from typing import Optional
from uuid import UUID

from sqlalchemy import create_engine, text
from sqlalchemy.orm import sessionmaker, Mapped, mapped_column
from sqlalchemy.ext.declarative import declarative_base

from . import config

logger = logging.getLogger(__name__)


def now_utc() -> datetime:
    return datetime.now(timezone.utc)


def now_utc_date() -> date:
    return now_utc().date()


DATABASE_URL = f"postgresql://{config.DB_USER}:{config.DB_PASSWORD}@{config.DB_HOST}:{config.DB_PORT}/{config.DB_NAME}"

engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()


class TelebirrPayment(Base):
    __tablename__ = "telebirr_payments"

    id: Mapped[int] = mapped_column(
        primary_key=True,
    )
    shipment_id: Mapped[UUID]
    app_id: Mapped[str]
    merch_code: Mapped[str]
    prepay_id: Mapped[str]
    merch_order_id: Mapped[str]
    trade_type: Mapped[str]
    trade_status: Mapped[Optional[str]]
    payment_order_id: Mapped[Optional[str]]
    total_amount: Mapped[str]
    trans_currency: Mapped[str]
    trade_end_time: Mapped[Optional[str]]
    trans_id: Mapped[Optional[str]]
    notify_time: Mapped[Optional[str]]

    created_at: Mapped[datetime] = mapped_column(default=now_utc)
    updated_at: Mapped[datetime] = mapped_column(default=now_utc, onupdate=now_utc)
    created_by: Mapped[int]
    updated_by: Mapped[int]


def init_db():
    Base.metadata.create_all(bind=engine)


def insert_transaction(
    prepay_id: str,
    merch_order_id: str,
    shipment_id: UUID,
    total_amount: str,
    merch_code: str,
    app_id: str,
    trans_currency: str = "ETB",
    trade_type: str = "Checkout",
):
    db = SessionLocal()
    try:
        logger.info(f"Inserting transaction with merch_order_id: {merch_order_id}")
        transaction = TelebirrPayment(
            merch_code=merch_code,
            app_id=app_id,
            prepay_id=prepay_id,
            merch_order_id=merch_order_id,
            shipment_id=shipment_id,
            total_amount=total_amount,
            trans_currency=trans_currency,
            trade_type=trade_type,
            created_by=1,
            updated_by=1,
        )
        db.add(transaction)
        db.commit()
        db.refresh(transaction)
        logger.info(
            f"Successfully inserted transaction with merch_order_id: {merch_order_id}"
        )
    except Exception as e:
        logger.error(
            f"Error inserting transaction with merch_order_id: {merch_order_id}, error: {e}"
        )
        db.rollback()
    finally:
        db.close()


def update_transaction(
    merch_order_id: str,
    payment_order_id: str,
    trade_status: str,
    trans_id: str,
    notify_time: str,
    trade_end_time: str,
    app_id: str,
    merch_code: str,
):
    db = SessionLocal()
    try:
        logger.info(f"Updating transaction with merch_order_id: {merch_order_id}")
        transaction = (
            db.query(TelebirrPayment)
            .filter(TelebirrPayment.merch_order_id == merch_order_id)
            .first()
        )
        if transaction:
            if transaction.app_id != app_id or transaction.merch_code != merch_code:
                logger.error(
                    f"app_id or merch_code mismatch for merch_order_id: {merch_order_id}"
                )
                return None

            transaction.payment_order_id = payment_order_id
            transaction.trade_status = trade_status
            transaction.trans_id = trans_id
            transaction.notify_time = notify_time
            transaction.trade_end_time = trade_end_time
            transaction.updated_by = 1  # Or get the user from the request context
            db.commit()
            db.refresh(transaction)
            logger.info(
                f"Successfully updated transaction with merch_order_id: {merch_order_id}"
            )
            return transaction
        else:
            logger.warning(
                f"Transaction not found with merch_order_id: {merch_order_id}"
            )
            return None
    except Exception as e:
        logger.error(
            f"Error updating transaction with merch_order_id: {merch_order_id}, error: {e}"
        )
        db.rollback()
        return None
    finally:
        db.close()


def mark_shipment_as_paid(shipment_id: UUID) -> bool:
    db = SessionLocal()
    try:
        logger.info(
            f"Marking shipment {shipment_id} as paid with payment status completed"
        )
        result = db.execute(
            text(
                "UPDATE shipments " "SET is_paid = :is_paid" "WHERE id = :shipment_id"
            ),
            {
                "is_paid": True,
                "shipment_id": str(shipment_id),
            },
        )
        if result.rowcount == 0:
            logger.warning(f"Shipment not found with id: {shipment_id}")
            db.rollback()
            return False

        db.commit()
        logger.info(f"Shipment {shipment_id} marked as paid")
        return True
    except Exception as e:
        logger.error(f"Error updating shipment {shipment_id}: {e}")
        db.rollback()
        return False
    finally:
        db.close()

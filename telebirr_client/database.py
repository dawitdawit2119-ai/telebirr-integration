from __future__ import annotations

from datetime import date
from datetime import datetime
from datetime import timezone
from sqlalchemy import create_engine, ForeignKey
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker, Mapped, mapped_column
from . import config
from uuid import UUID
from typing import Optional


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
    finally:
        db.close()

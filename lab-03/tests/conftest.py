import os
import sys
from pathlib import Path
import pytest

LAB_DIR = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(LAB_DIR))
os.environ.pop("DATABASE_URL", None)

import app as shop_app


@pytest.fixture
def client(tmp_path, monkeypatch):
    monkeypatch.setattr(
        shop_app,
        "COUNTER_FILE",
        tmp_path / "visits.txt",
    )
    monkeypatch.setattr(shop_app, "DATABASE_URL", None)

    shop_app.app.config.update(TESTING=True)

    with shop_app.app.test_client() as test_client:
        yield test_client

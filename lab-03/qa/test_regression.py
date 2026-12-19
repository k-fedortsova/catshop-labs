import os
import pytest
import requests


BASE = os.environ.get("QA_BASE_URL", "http://localhost:8080")
PARTNER = os.environ.get("QA_PROFILE", "") == "partner"


def test_ready_reports_postgres_store():
    response = requests.get(f"{BASE}/ready", timeout=5)

    assert response.status_code == 200

    data = response.json()
    assert data["ready"] is True
    assert data["store"] == "postgres"


def test_visits_uses_postgres():
    response = requests.get(f"{BASE}/visits", timeout=5)

    assert response.status_code == 200

    data = response.json()
    assert data["store"] == "postgres"
    assert data["visits"] >= 1


def test_missing_partner_returns_expected_502():
    if PARTNER:
        pytest.skip("Partner is enabled in this QA profile")

    response = requests.get(
        f"{BASE}/price/MK-II",
        timeout=10,
    )

    assert response.status_code == 502

    data = response.json()
    assert data["sku"] == "MK-II"
    assert data["error"]
    assert data["source"] == "http://partner:8080/v1/catalog/MK-II"


def test_partner_returns_expected_catalog_response():
    if not PARTNER:
        pytest.skip("Partner is not enabled in this QA profile")

    response = requests.get(
        f"{BASE}/price/MK-II",
        timeout=10,
    )

    assert response.status_code == 200

    data = response.json()

    assert data["sku"] == "MK-II"
    assert data["price"] == "1234.56"
    assert data["currency"] == "UAH"
    assert data["source"] == "http://partner:8080/v1/catalog/MK-II"

import sys
from pathlib import Path

BACKEND_DIR = Path(__file__).resolve().parents[1]
if str(BACKEND_DIR) not in sys.path:
    sys.path.insert(0, str(BACKEND_DIR))

from fastapi.testclient import TestClient
from main import app

client = TestClient(app)


def test_app_instancia_valida():
    assert app is not None


def test_docs_responde():
    response = client.get("/docs")
    assert response.status_code == 200
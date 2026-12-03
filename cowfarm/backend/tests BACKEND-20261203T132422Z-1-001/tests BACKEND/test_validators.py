import sys
from pathlib import Path
import pytest

BACKEND_DIR = Path(__file__).resolve().parents[1]
if str(BACKEND_DIR) not in sys.path:
    sys.path.insert(0, str(BACKEND_DIR))

from schemas.validators import validar_texto_seguro


def test_validar_texto_seguro_limpia_espacios():
    assert validar_texto_seguro("  Leche fresca de finca  ") == "Leche fresca de finca"


def test_validar_texto_seguro_permite_none():
    assert validar_texto_seguro(None) is None


def test_validar_texto_seguro_permite_texto_normal_con_puntuacion():
    texto = "Queso campesino 500g - entrega en Bogotá, vereda El Hato."
    assert validar_texto_seguro(texto) == texto


@pytest.mark.parametrize(
    "entrada_peligrosa",
    [
        "<script>alert('xss')</script>",
        "<img src=x onerror=alert(1)>",
        "<body onload='malicioso()'>",
        "<button onclick=hack()>Clic</button>",
        "javascript:alert(1)",
        "JAVASCRIPT:void(0)",
        "<svg/onload=alert(1)>",
        "texto con <b>negrita html</b>",
    ],
)
def test_validar_texto_seguro_bloquea_patrones_xss(entrada_peligrosa):
    with pytest.raises(ValueError) as exc_info:
        validar_texto_seguro(entrada_peligrosa)
    assert "VALIDACIÓN BLOQUEADA" in str(exc_info.value)
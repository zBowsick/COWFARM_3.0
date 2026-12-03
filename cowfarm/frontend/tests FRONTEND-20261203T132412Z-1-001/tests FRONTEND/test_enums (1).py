import sys
from pathlib import Path
import pytest

BACKEND_DIR = Path(__file__).resolve().parents[1]
if str(BACKEND_DIR) not in sys.path:
    sys.path.insert(0, str(BACKEND_DIR))

from schemas.enums import EstadoPago, EstadoPedido, MetodoPago, RolUsuario


def test_rol_usuario_valores():
    assert RolUsuario.VENDEDOR.value == "vendedor"
    assert RolUsuario.COMPRADOR.value == "comprador"
    assert RolUsuario.ADMINISTRADOR.value == "administrador"
    assert RolUsuario.DISTRIBUIDOR.value == "distribuidor"
    assert len(RolUsuario) == 4
    assert isinstance(RolUsuario.VENDEDOR, str)


def test_metodo_pago_valores():
    esperados = {"EFECTIVO", "NEQUI", "DAVIPLATA", "TRANSFERENCIA", "TARJETA"}
    assert {item.value for item in MetodoPago} == esperados
    assert MetodoPago("NEQUI") == MetodoPago.NEQUI


def test_estado_pago_valores():
    assert [e.value for e in EstadoPago] == ["PENDIENTE", "PAGADO", "RECHAZADO"]
    assert EstadoPago.PAGADO == "PAGADO"


def test_estado_pedido_valores():
    esperados = [
        "PENDIENTE",
        "ACEPTADO",
        "EN_PREPARACION",
        "EN_CAMINO",
        "ENTREGADO",
        "CANCELADO",
    ]
    assert [e.value for e in EstadoPedido] == esperados
    assert EstadoPedido.EN_CAMINO.value == "EN_CAMINO"


@pytest.mark.parametrize(
    "enum_cls,valor_invalido",
    [
        (RolUsuario, "invitado"),
        (MetodoPago, "PSE"),
        (EstadoPago, "APROBADO"),
        (EstadoPedido, "DEVUELTO"),
    ],
)
def test_enums_rechazan_valores_invalidos(enum_cls, valor_invalido):
    with pytest.raises(ValueError):
        enum_cls(valor_invalido)
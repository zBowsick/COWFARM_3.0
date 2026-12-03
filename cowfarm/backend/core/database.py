import os
from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.engine import URL
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker

from core.config import ENV_FILE

# El `.env` ahora vive en la raíz del proyecto unificado (no en backend/).
# En Render no hay `.env`: las variables se configuran en el panel (Environment).
load_dotenv(ENV_FILE)

DB_USER     = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST     = os.getenv("DB_HOST")
DB_PORT     = os.getenv("DB_PORT", "3306")
DB_NAME     = os.getenv("DB_NAME")

# URL.create escapa bien contraseñas con caracteres especiales (@, #, /, ...).
SQLALCHEMY_DATABASE_URL = URL.create(
    "mysql+pymysql",
    username=DB_USER,
    password=DB_PASSWORD,
    host=DB_HOST,
    port=int(DB_PORT),
    database=DB_NAME,
)

# Las bases de datos en la nube (TiDB Cloud, Aiven, etc.) exigen conexión
# cifrada (SSL/TLS). Actívala con DB_SSL=true. Opcionalmente, DB_SSL_CA con la
# ruta del certificado CA; sin ella se usan los certificados del sistema.
connect_args = {}
if os.getenv("DB_SSL", "false").lower() in ("1", "true", "yes", "si", "sí"):
    ca = os.getenv("DB_SSL_CA") or "/etc/ssl/certs/ca-certificates.crt"
    connect_args["ssl"] = {"ca": ca} if os.path.exists(ca) else {"check_hostname": False}

engine = create_engine(
    SQLALCHEMY_DATABASE_URL,
    connect_args=connect_args,
    pool_pre_ping=True,   # reconecta si la nube cerró una conexión inactiva
    pool_recycle=280,
)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

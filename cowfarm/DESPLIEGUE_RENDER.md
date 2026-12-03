# Desplegar CowFarm en Render

Un solo Web Service en Render sirve la API (FastAPI) y la app React compilada.
La base de datos MySQL va aparte (Render no ofrece MySQL): se usa TiDB Cloud Starter (gratis, compatible con MySQL).

## 1. Base de datos (TiDB Cloud)
1. Crea una cuenta en https://tidbcloud.com y crea un clúster **Starter**, en una región de AWS cercana (p. ej. us-east-1).
2. Botón **Connect**: genera la contraseña y anota Host, Port (4000), User (tipo `xxxx.root`).
3. Abre **SQL Editor** y ejecuta: `CREATE DATABASE cowfarm;`
4. Desde tu PC, importa los datos (el archivo trae solo la base cowfarm):
   ```
   mysql -h HOST -P 4000 -u USUARIO -p --ssl cowfarm < database/cowfarm_render.sql
   ```
   En XAMPP (Windows) el cliente está en `C:\xampp\mysql\bin\mysql.exe`. También sirve DBeaver o MySQL Workbench (con SSL activado).

## 2. GitHub
Sube el proyecto a un repositorio. El `.env` NO se sube (ya está en `.gitignore`).

## 3. Render → New → Web Service
| Campo | Valor |
|---|---|
| Language | Python 3 |
| Root Directory | (vacío) |
| Build Command | `bash render-build.sh` |
| Start Command | `cd backend && uvicorn main:app --host 0.0.0.0 --port $PORT` |
| Instance Type | Free |

## 4. Variables de entorno (Environment)
```
PYTHON_VERSION=3.12.8
DB_HOST=<host de TiDB>
DB_PORT=4000
DB_USER=<usuario de TiDB>
DB_PASSWORD=<contraseña de TiDB>
DB_NAME=cowfarm
DB_SSL=true
SECRET_KEY=<cadena larga aleatoria>
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=525600
ALLOWED_ORIGINS=https://TU-SERVICIO.onrender.com
FRONTEND_URL=https://TU-SERVICIO.onrender.com
GOOGLE_CLIENT_ID= / VITE_GOOGLE_CLIENT_ID=   (mismo valor, opcional)
FACEBOOK_APP_ID= / FACEBOOK_APP_SECRET= / VITE_FACEBOOK_APP_ID=  (opcional)
SMTP_HOST, SMTP_PORT, SMTP_USER, SMTP_PASSWORD, CONTACT_EMAIL_TO
```
No crees `VITE_API_BASE_URL`: el script de compilación la deja vacía para que el frontend llame a la API en el mismo dominio.
Las variables `VITE_*` se leen al compilar: si las cambias, haz **Manual Deploy → Clear build cache & deploy**.

## Limitaciones del plan gratis
- El servicio se duerme tras 15 min sin visitas; la primera visita tarda ~1 min.
- Las imágenes que suban los usuarios (`backend/uploads/productos`) se borran en cada redeploy o reinicio.
- El correo por SMTP (puertos 465/587) está bloqueado en el plan gratis.

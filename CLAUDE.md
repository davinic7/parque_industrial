# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Descripción del Proyecto

**Parque Industrial de Catamarca** — portal PHP y panel de administración para un parque industrial en Argentina. Tres interfaces: sitio público, panel de empresa (`/empresa`) y panel de ministerio (`/ministerio`).

Requisitos: PHP 8.x (`pdo_mysql`, `curl`, `json`), MySQL/MariaDB.

## Comandos de Desarrollo

```bash
# Servidor de desarrollo local (raíz web: public/)
php -S localhost:8080 -t public

# Importar esquema (primera vez)
mysql -u root -p parque_industrial < database/parque_industrial_v2.sql

# Docker
docker build -t parque-industrial .
docker run -p 80:8080 --env-file .env parque-industrial

# Tests E2E (Playwright — requiere npm install primero)
npm test           # SLOW_MO=400
npm run test:fast  # SLOW_MO=0
```

Sin paso de compilación — JS/CSS se sirven tal cual.

## Configuración del Entorno

Copiar `.env.example` a `.env`. Variables clave:

- `APP_ENV` — `development` | `production` (controla la visualización de errores)
- `SITE_URL` — URL base (ej. `http://localhost:8080`)
- `DB_*` — conexión MySQL; usar `DB_SSL_CA=config/ca.pem` para bases en la nube (Aiven, etc.)
- `CLOUDINARY_*` — requerido para subidas persistentes en producción (Render borra el disco al redesplegar)
- `CRON_SECRET` — valida las solicitudes HTTP a las tareas programadas
- `RESEND_API_KEY` — email transaccional; si no está definido, los emails se omiten silenciosamente en desarrollo
- `FEATURE_CENTRO_COMS=1` — feature flag para habilitar el sistema de mensajería

## Arquitectura

### Estructura de Páginas

Sin framework, sin router — PHP tradicional con un archivo por página:

```
public/           → raíz del servidor web
  index.php       → página de inicio
  login.php       → login compartido para todos los roles
  empresa/        → panel empresa (11 páginas)
  ministerio/     → panel ministerio (27 páginas)
  api/comunicaciones/  → API de mensajería (8 endpoints)
  ministerio/cron/     → tareas programadas via HTTP
config/           → config.php (constantes + inicio de sesión), database.php (singleton PDO)
includes/         → auth.php, funciones.php, headers/footers de layout, comunicaciones.php
database/         → esquema SQL + parches de migración manuales
```

Cada página sigue el mismo patrón:
1. `require_once __DIR__ . '/../../config/config.php'`
2. Guard de rol (solo páginas protegidas)
3. Procesar POST si corresponde
4. Consultar la base de datos
5. Incluir header de layout → renderizar HTML → incluir footer de layout

### Roles de Usuario

| Rol | Ruta | Propósito |
|-----|------|-----------|
| `empresa` | `/empresa/*` | Autogestión: perfil, formularios, publicaciones, mensajería |
| `ministerio` | `/ministerio/*` | Administración: empresas, aprobaciones, reportes, contenido del sitio |
| `admin` | Igual que ministerio | Superusuario (sin UI separada) |

El sitio público (`/`, `/empresas.php`, `/noticias.php`, `/mapa.php`, etc.) no requiere autenticación.

### Autenticación y Sesiones

`includes/auth.php` — clase `Auth`: login, logout, verificación de roles, bloqueo por IP (5 intentos → bloqueo de 15 min), recuperación de contraseña por token de email.

Patrón de guard al inicio de cada página protegida:
```php
if (!$auth->requireRole(['empresa'], PUBLIC_URL . '/login.php')) exit;
```

Claves de sesión: `user_id`, `user_email`, `user_rol`, `empresa_id`, `logged_in`, `login_time`, `csrf_token`.

### Flujo de Datos

1. POST del formulario → misma página o endpoint de API
2. Verificación CSRF: `verify_csrf($_POST['csrf_token'])`
3. Consulta PDO con prepared statements (solo placeholders `?` — sin interpolación de variables en SQL)
4. `set_flash()` → `redirect()` → `show_flash()` en la siguiente página

### Funciones Auxiliares Clave (`includes/funciones.php`)

- `e($str)` — escape HTML; usar en todo dato del usuario que se muestre en HTML
- `csrf_field()` / `verify_csrf()` — protección CSRF
- `set_flash()` / `get_flash()` / `show_flash()` — mensajes flash de sesión
- `redirect($url)` — header Location + exit
- `upload_image_storage()` — enruta automáticamente a Cloudinary o a `public/uploads/` local
- `log_activity($user_id, $action, $description)` — registro de auditoría en `log_actividad`
- `get_config($key)` — lee configuración editable desde la tabla `configuracion_sitio`
- `format_date()`, `format_number()`, `format_currency()` — formato localizado (es-AR)

### Subida de Archivos

Estrategia de doble ruta: si las variables `CLOUDINARY_*` están definidas → subir a Cloudinary (devuelve URL absoluta). Si no → escribir en `public/uploads/` (efímero; no apto para Render sin Cloudinary).

### Base de Datos

Singleton PDO mediante `getDB()` desde `config/database.php`. Tablas clave:

- `empresas` / `usuarios` — perfiles de empresa y cuentas de acceso
- `datos_empresa` — envíos de datos periódicos (empleados, producción, exportaciones)
- `formularios_dinamicos` + `formulario_preguntas` + `formulario_respuestas` — formularios personalizados creados por el ministerio
- `conversaciones` + `mensajes_v2` + `adjuntos_mensajes` — sistema de mensajería
- `publicaciones` — noticias de empresa pendientes de aprobación del ministerio
- `notificaciones`, `banners_home`, `configuracion_sitio`, `log_actividad`, `login_attempts`
- `v_empresas_completas` — vista: porcentaje de completitud del perfil
- `v_estadisticas_generales` — vista: estadísticas agregadas

Migraciones manuales: agregar archivos SQL a `database/` y ejecutarlos manualmente — sin herramienta de migración.

### Sistema de Mensajería (`FEATURE_CENTRO_COMS`)

API REST en `public/api/comunicaciones/` (8 endpoints): `listar`, `conversacion`, `enviar`, `borrador`, `adjuntar`, `marcar`, `badge`, `plantillas`. Lógica de negocio en `includes/comunicaciones.php`. Tanto empresa como ministerio tienen su página de dashboard `/comunicaciones.php`.

### Tareas Programadas (Cron)

Scripts HTTP en `public/ministerio/cron/`, validados con `CRON_SECRET` en `includes/cron_guard.php`. Tareas: limpiar intentos de login, expirar tokens de recuperación, enviar recordatorios de formularios. Sin cola ni lógica de reintento.

### Frontend

- **Bootstrap 5.3.2** — todo el layout, modales, formularios (CDN)
- **Leaflet.js 1.9.4** + tiles satelitales Esri — mapa interactivo (`public/js/parque-leaflet.js`)
- **Vanilla JS** (`public/js/main.js`) — animaciones de scroll, cierre de alertas, tooltips, confirmaciones de borrado
- Sin npm ni bundler para el código de la aplicación

## Invariantes de Seguridad

- Siempre usar `e()` al mostrar cualquier dato ingresado por el usuario en HTML
- Siempre usar prepared statements de PDO — nunca interpolar variables en cadenas SQL
- Siempre verificar `verify_csrf($_POST['csrf_token'])` en cada handler POST
- `password_hash()` / `password_verify()` para todas las contraseñas

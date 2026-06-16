# Portal Digital del Parque Industrial de Catamarca
## Documento de presentación del sistema — para NotebookLM

---

## ¿Qué es este sistema?

El **Portal Digital del Parque Industrial de Catamarca** es una plataforma web desarrollada en PHP que digitaliza la gestión del Parque Industrial El Pantanillo, ubicado sobre la Ruta Nacional 38 en San Fernando del Valle de Catamarca, Argentina.

El sistema conecta a tres actores clave:
- **Ciudadanos y visitantes** que quieren conocer el parque y sus empresas
- **Empresas radicadas** que gestionan su perfil, declaran datos y se comunican con el Estado
- **El Ministerio de Industria, Comercio y Empleo** que supervisa, aprueba y administra todo el ecosistema

---

## El problema que resuelve

Antes de este portal, la gestión del parque industrial era manual y dispersa:
- Las empresas enviaban datos de producción, empleo y consumos en papel o por correo
- El ministerio no tenía visibilidad en tiempo real del estado de cada empresa
- El público no podía consultar el directorio de empresas ni las estadísticas del parque
- No existía un canal formal de comunicación entre empresas y el organismo gubernamental

El portal digitaliza y centraliza todo ese proceso.

---

## Los tres grandes módulos del sistema

### 1. Sitio Público (sin login)

Es la "ventana" del parque hacia la sociedad. Cualquier persona puede acceder y ver:

**Página de inicio:**
- Carrusel de banners configurables con imágenes o videos
- Indicadores destacados del parque: empresas activas, empleados generados, sectores industriales, zonas industriales
- Gráfico interactivo de industrias por sector (torta / doughnut)
- Mapa satelital del polígono del Parque Industrial El Pantanillo usando Leaflet.js
- Galería de las 6 empresas más visitadas
- Últimas noticias publicadas por las empresas
- Franja de dato impacto editable ("¿Sabías que…?")
- Botonera de accesos rápidos

**Directorio de empresas:**
- Listado completo de empresas activas con buscador y filtro por rubro
- Tarjetas con logo, nombre, rubro, descripción y datos de contacto
- Página de perfil individual por empresa

**Mapa interactivo:**
- Vista satelital con el polígono del parque demarcado
- Marcadores de cada empresa con su ubicación dentro del parque
- Ventanas emergentes con información básica de cada empresa
- Tecnología: Leaflet.js con tiles satelitales Esri

**Estadísticas públicas:**
- Gráfico circular de industrias por sector
- Barras de distribución por rubro
- Distribución geográfica por zonas
- Gráfico de evolución del empleo declarado por período
- Consumos energéticos del último período (electricidad en kWh, agua y gas en m³)
- Gráfico de huella de carbono en toneladas de CO₂ equivalente (tCO₂e) por año

**Otras páginas:**
- El Parque: historia institucional, servicios e infraestructura disponibles, mapa y contacto
- Noticias: publicaciones aprobadas por el ministerio
- Presentar proyecto: formulario para que nuevas empresas presenten su solicitud de radicación

---

### 2. Panel de Empresa (login requerido, rol "empresa")

Cada empresa radicada tiene acceso a su propio panel privado donde puede autogestionar su información.

**Dashboard principal:**
- Bienvenida con nombre de la empresa y estado actual (activa / pendiente / suspendida / inactiva)
- "Primeros pasos" — guía de onboarding para completar el perfil y presentar formularios
- 4 métricas clave: visitas al perfil, % de perfil completo, total de publicaciones, estado de la declaración del período actual
- Acciones rápidas: editar perfil, nueva publicación, declaración jurada
- Panel de consumos y producción: empleados, energía (kWh), agua (m³), gas (m³), uso de capacidad instalada, producción mensual
- Línea de tiempo de actividad reciente (logins, ediciones de perfil, envíos de formularios)
- Panel de notificaciones del ministerio

**Perfil de empresa:**
- Edición de datos comerciales: nombre, CUIT, rubro, descripción, logo, dirección, teléfono, email de contacto, nombre del contacto
- Subida de logo (a Cloudinary en producción o a disco local en desarrollo)
- Galería de imágenes de la empresa
- Barra de progreso de completitud del perfil (incentiva llegar al 100%)

**Formularios / Declaración jurada:**
- Formulario de declaración periódica (trimestral) de datos operativos:
  - Dotación de personal (empleados permanentes, temporales, mujeres, con discapacidad)
  - Consumo de energía eléctrica, agua y gas
  - Producción mensual y unidad de medida
  - Exportaciones e inversiones
  - Emisiones de CO₂
  - Uso de capacidad instalada
- Los datos enviados quedan en estado "enviado" hasta que el ministerio los aprueba o rechaza
- Formularios dinámicos personalizados: el ministerio puede crear formularios con preguntas a medida que las empresas deben completar

**Publicaciones:**
- Las empresas pueden publicar noticias, eventos o comunicados
- El ministerio revisa y aprueba o rechaza antes de que sean visibles al público
- Edición con imagen destacada

**Comunicaciones (Centro de Comunicaciones):**
- Sistema de mensajería interna tipo email entre empresas y el ministerio
- Soporte para adjuntos de archivos
- Bandeja de entrada, borradores y plantillas de mensajes
- Badge con cantidad de mensajes no leídos

**Mis datos:**
- Historial de declaraciones enviadas
- Métricas históricas de producción y consumos

---

### 3. Panel del Ministerio (login requerido, rol "ministerio" o "admin")

Es el centro de control desde donde los funcionarios administran todo el sistema.

**Dashboard:**
- Indicadores en tiempo real: empresas activas, empresas pendientes de verificación, formularios pendientes de revisión, publicaciones a revisar, total de empleados declarados, visitas del mes
- Gráfico de empresas por rubro
- Mini mapa satelital del parque
- Actividad reciente del sistema (log de acciones)
- Accesos rápidos: gestionar empresas, revisar formularios, ver gráficos, publicaciones, comunicaciones

**Gestión de empresas:**
- Listado con filtros (por estado, rubro, zona)
- Ver detalle de cada empresa: perfil completo, historial de declaraciones, publicaciones, métricas
- Editar datos de empresa
- Cambiar estado: activar, suspender, desactivar
- Registrar nueva empresa directamente desde el panel
- Exportar datos a CSV

**Revisión de formularios / declaraciones:**
- Lista de declaraciones enviadas pendientes de revisión
- Vista de cada declaración con todos los datos declarados
- Aprobar o rechazar (con mensaje de motivo)
- Vista de impresión para cada formulario
- Historial de períodos anteriores por empresa

**Formularios dinámicos:**
- El ministerio puede crear formularios personalizados con preguntas a medida
- Tipos de preguntas: texto, número, opción múltiple, archivo adjunto
- Asignación de formularios a empresas específicas o a todas
- Seguimiento de qué empresas completaron cada formulario

**Gestión de publicaciones:**
- Lista de noticias/publicaciones pendientes de revisión de todas las empresas
- Aprobar o rechazar con comentario

**Comunicaciones (Centro de Comunicaciones):**
- Misma funcionalidad de mensajería que las empresas, pero en la perspectiva del ministerio
- Puede ver todas las conversaciones de todas las empresas
- Plantillas de mensajes reutilizables

**Contenido del sitio público:**
- Editar textos de la página "El Parque" (título, subtítulo, descripción institucional)
- Gestionar banners del carrusel de inicio (imágenes y videos)
- Configurar los servicios e infraestructura que se muestran
- Editar estadísticas visibles al público
- Configurar la huella de carbono anual
- Gestionar el dato impacto de la franja de inicio

**Lotes del parque:**
- Alta, baja y modificación de lotes industriales con geometría geoespacial
- Cada lote tiene número, superficie, estado (disponible/ocupado/reservado) y empresa asignada
- Visualización en el mapa interactivo

**Gráficos y reportes:**
- Gráficos de distribución de empresas por rubro, sector y zona
- Evolución del empleo a lo largo del tiempo
- Consumos energéticos acumulados del parque
- Huella de carbono
- Exportación de reportes

**Solicitudes de proyecto:**
- Lista de solicitudes de radicación presentadas desde el sitio público
- Gestión del proceso de admisión de nuevas empresas

---

## Seguridad y autenticación

El sistema cuenta con un robusto mecanismo de seguridad:

- **Login único** para todos los roles en `/login.php`
- **Control de sesiones** con datos de usuario, rol y empresa almacenados en sesión PHP
- **Bloqueo por IP**: tras 5 intentos fallidos consecutivos de login, la IP queda bloqueada por 15 minutos
- **Recuperación de contraseña** por token enviado al email
- **Protección CSRF** en todos los formularios POST mediante tokens de sesión
- **Escape HTML** (`e()`) en toda salida de datos de usuario para prevenir XSS
- **Prepared statements PDO** en todas las consultas para prevenir inyección SQL
- **Contraseñas hasheadas** con `password_hash()` / `password_verify()`

---

## Tecnología utilizada

| Componente | Tecnología |
|------------|------------|
| Backend | PHP 8.x |
| Base de datos | MySQL / MariaDB |
| ORM / DB | PDO (sin ORM, queries directos) |
| Frontend | Bootstrap 5.3.2 (CDN) |
| Gráficos | Chart.js (CDN) |
| Mapas | Leaflet.js 1.9.4 + tiles satelitales Esri |
| Íconos | Bootstrap Icons + Font Awesome |
| Subida de archivos | Cloudinary (producción) / disco local (desarrollo) |
| Email transaccional | Resend API |
| Deploy | Render (o Docker) |
| Estructura | Sin framework, sin router, un archivo PHP por página |

---

## Flujo de datos típico

### Ciclo de declaración jurada trimestral

1. **Empresa** accede a su panel → Formularios → completa la declaración del período en curso
2. Los datos (empleados, energía, agua, gas, producción, CO₂) quedan en estado **"borrador"** hasta que la empresa los envía
3. Al enviar, quedan en estado **"enviado"** y aparecen en el panel del ministerio
4. **Ministerio** revisa los datos → puede **aprobar** (datos pasan a estadísticas públicas) o **rechazar** con observaciones
5. Si fue rechazado, la empresa recibe una notificación y puede corregir y reenviar
6. Una vez aprobados, los datos alimentan los gráficos públicos de estadísticas

### Alta de nueva empresa

1. Emprendedor completa el formulario de "Presentar proyecto" en el sitio público
2. El ministerio recibe la solicitud en el panel de "Solicitudes de proyecto"
3. Si se aprueba, el ministerio registra la empresa desde "Nueva empresa" y crea su usuario de acceso
4. La empresa queda en estado **"pendiente"** hasta que el ministerio verifica sus datos
5. Una vez verificada, pasa a estado **"activa"** y aparece en el directorio público

---

## Infraestructura del Parque Industrial El Pantanillo

El parque ofrece a las empresas radicadas:

- **Red eléctrica**: media y baja tensión para demanda industrial
- **Agua potable**: red de distribución y sistema de pozos
- **Gas natural**: red disponible para procesos industriales
- **Accesos viales**: rutas pavimentadas para transporte de cargas pesadas
- **Seguridad**: vigilancia y control de acceso las 24 horas
- **Conectividad**: telecomunicaciones y fibra óptica

---

## Sectores industriales presentes

Los principales rubros industriales del parque incluyen:

- **Textil e indumentaria** (mayor cantidad de empresas)
- **Construcción y materiales**
- **Metalúrgica y equipos industriales**
- **Alimentos y bebidas**
- **Transporte y logística**
- **Reciclado y residuos**
- **Hormigón y prefabricados**
- **Calzado**
- **Servicios industriales**

---

## Impacto del parque industrial

- Generación de **empleo directo** en la provincia de Catamarca
- Concentración de empresas de **múltiples rubros** en un polo productivo
- Monitoreo de **huella de carbono** para promover la sustentabilidad
- Infraestructura compartida que reduce costos para las empresas radicadas
- Vinculación directa entre el sector privado industrial y el **Ministerio de Industria, Comercio y Empleo**

---

## Resumen ejecutivo del sistema digital

El portal digital cumple cuatro funciones esenciales:

1. **Transparencia pública**: cualquier ciudadano puede consultar en tiempo real qué empresas conforman el parque, cuántos empleos genera, en qué sectores opera y cuál es su huella ambiental.

2. **Autogestión empresarial**: cada empresa radicada tiene su propio panel donde actualiza su información comercial, declara sus datos operativos periódicos y se comunica con el organismo de gobierno.

3. **Control y supervisión ministerial**: el Ministerio tiene visibilidad completa y en tiempo real de todas las empresas, puede aprobar o rechazar declaraciones, gestionar el contenido del sitio público y generar reportes estadísticos.

4. **Comunicación oficial**: el Centro de Comunicaciones reemplaza el correo informal por un canal trazable y documentado entre empresas y el Estado.

---

*Documento generado para uso en NotebookLM. Última actualización: junio 2026.*

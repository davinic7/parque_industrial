# Guion de Screenshots — Parque Industrial de Catamarca
## Para video de presentacion al Ministerio (17/06/2026)

Servidor local: **http://localhost:8080**

> Tip: Para cada screenshot usa pantalla completa (F11 en el navegador) y resolucion 1920x1080 para que quede uniforme. Numera los archivos como 01_home.png, 02_empresas.png, etc.

---

## BLOQUE 1 — SITIO PUBLICO (lo que ve el ciudadano)

Lo que queremos transmitir: *"El parque tiene presencia digital profesional, accesible a cualquier persona."*

### Screenshot 1 — Home (Hero + Estadisticas)
- **URL:** http://localhost:8080/
- **Que capturar:** El carrusel de banners arriba y los cuadros de estadisticas (empresas, empleados, rubros)
- **Texto guia para el video:** "Esta es la pagina principal del portal. Muestra un resumen ejecutivo del parque: cantidad de empresas activas, empleados totales y sectores productivos. Los banners del carrusel son editables por el ministerio."

### Screenshot 2 — Home (Sectores + Mapa)
- **URL:** http://localhost:8080/ (scroll abajo)
- **Que capturar:** Grafico de industrias por sector y la zona del parque en el mini-mapa
- **Texto guia:** "Mas abajo se ve la distribucion por rubro con un grafico interactivo, y una vista previa de la ubicacion del parque."

### Screenshot 3 — Directorio de Empresas
- **URL:** http://localhost:8080/empresas.php
- **Que capturar:** Listado de empresas con filtros de rubro, ubicacion y buscador
- **Texto guia:** "Cualquier persona puede buscar empresas del parque, filtrar por rubro o ubicacion. Cada tarjeta muestra el logo, nombre y rubro de la empresa."

### Screenshot 4 — Perfil Publico de una Empresa
- **URL:** http://localhost:8080/empresa.php?id=1 (elegir una empresa que tenga logo y datos completos)
- **Que capturar:** La ficha completa de la empresa con logo, datos de contacto, descripcion
- **Texto guia:** "Haciendo clic en una empresa se accede a su ficha publica con toda la informacion de contacto, rubro y descripcion."

### Screenshot 5 — Mapa Interactivo
- **URL:** http://localhost:8080/mapa.php
- **Que capturar:** Mapa con vista satelital mostrando el poligono del parque y marcadores de empresas. Hacer clic en un marcador para que se vea el popup.
- **Texto guia:** "El mapa interactivo muestra la ubicacion real de las empresas con imagenes satelitales. Al hacer clic en un marcador se ve la info de la empresa. Se pueden gestionar los lotes del parque."

### Screenshot 6 — Estadisticas Publicas
- **URL:** http://localhost:8080/estadisticas.php
- **Que capturar:** Los graficos de empresas por rubro y por ubicacion
- **Texto guia:** "La seccion de estadisticas ofrece datos abiertos del parque: distribucion por rubro, por ubicacion y totales generales."

### Screenshot 7 — Noticias
- **URL:** http://localhost:8080/noticias.php
- **Que capturar:** Listado de publicaciones/noticias aprobadas
- **Texto guia:** "Las noticias del parque se publican aca. Las empresas pueden proponer publicaciones y el ministerio las aprueba antes de hacerlas visibles."

### Screenshot 8 — Presentar Proyecto
- **URL:** http://localhost:8080/presentar-proyecto.php
- **Que capturar:** El formulario para que una empresa nueva solicite ingreso al parque
- **Texto guia:** "Una empresa interesada en instalarse puede completar este formulario de solicitud directamente desde el sitio web."

---

## BLOQUE 2 — PANEL DE EMPRESA (autoservicio)

Lo que queremos transmitir: *"Las empresas gestionan sus propios datos sin depender del ministerio."*

> Para este bloque necesitas loguearte como una empresa.
> **URL Login:** http://localhost:8080/login.php

### Screenshot 9 — Login
- **URL:** http://localhost:8080/login.php
- **Que capturar:** La pantalla de login
- **Texto guia:** "El acceso al sistema es unificado: empresas y ministerio usan la misma pantalla de login. El sistema detecta el rol automaticamente."

### Screenshot 10 — Dashboard Empresa
- **URL:** http://localhost:8080/empresa/dashboard.php
- **Que capturar:** Dashboard con tarjetas de estado, porcentaje de perfil completo, notificaciones, metricas de consumo
- **Texto guia:** "Al ingresar, la empresa ve su dashboard con un resumen: estado de la cuenta, completitud del perfil, formularios pendientes, ultimas notificaciones y metricas operativas."

### Screenshot 11 — Perfil de la Empresa (edicion)
- **URL:** http://localhost:8080/empresa/perfil.php
- **Que capturar:** Formulario de edicion del perfil con logo, datos de contacto, redes sociales
- **Texto guia:** "Cada empresa puede actualizar su perfil: logo, descripcion, datos de contacto, redes sociales y ubicacion. Todo se refleja automaticamente en el sitio publico."

### Screenshot 12 — Formulario de Datos Periodicos
- **URL:** http://localhost:8080/empresa/mis-datos.php
- **Que capturar:** Formulario de envio de datos (empleados, produccion, consumos, exportaciones)
- **Texto guia:** "Periodicamente las empresas envian datos de produccion, empleo, consumo de energia/agua/gas y exportaciones. Estos datos alimentan los reportes del ministerio."

### Screenshot 13 — Formularios Dinamicos
- **URL:** http://localhost:8080/empresa/formularios.php
- **Que capturar:** Lista de formularios personalizados pendientes de respuesta
- **Texto guia:** "El ministerio puede crear formularios personalizados y asignarlos a las empresas. Aca la empresa ve cuales tiene pendientes y cuales ya respondio."

### Screenshot 14 — Publicaciones de la Empresa
- **URL:** http://localhost:8080/empresa/publicaciones.php
- **Que capturar:** Lista de publicaciones con estado (pendiente/aprobada/rechazada)
- **Texto guia:** "Las empresas pueden proponer noticias que, una vez aprobadas por el ministerio, se publican en la seccion de noticias del sitio."

### Screenshot 15 — Centro de Comunicaciones (Empresa)
- **URL:** http://localhost:8080/empresa/comunicaciones.php
- **Que capturar:** Bandeja de mensajes con conversaciones activas
- **Texto guia:** "El sistema de mensajeria permite comunicacion directa y trazable entre la empresa y el ministerio. Se pueden adjuntar archivos y usar plantillas predefinidas."

---

## BLOQUE 3 — PANEL DEL MINISTERIO (administracion)

Lo que queremos transmitir: *"El ministerio tiene control total: aprueba empresas, gestiona formularios, ve reportes y administra el contenido del sitio."*

> Cerrar sesion de empresa y loguearte como ministerio.

### Screenshot 16 — Dashboard Ministerio
- **URL:** http://localhost:8080/ministerio/dashboard.php
- **Que capturar:** Vista completa del dashboard con KPIs (empresas activas, pendientes, empleados, formularios), grafico de rubros, mapa y actividad reciente
- **Texto guia:** "El dashboard del ministerio muestra de un vistazo: empresas activas y pendientes, total de empleados, formularios por revisar, publicaciones en revision, distribucion por rubro y la actividad reciente del sistema."

### Screenshot 17 — Gestion de Empresas
- **URL:** http://localhost:8080/ministerio/empresas.php
- **Que capturar:** Tabla de empresas con filtros, estados (activa/pendiente/inactiva) y acciones
- **Texto guia:** "Desde aca el ministerio gestiona todas las empresas: puede filtrar por estado o rubro, ver el detalle, editar datos o aprobar solicitudes pendientes."

### Screenshot 18 — Detalle de Empresa (vista ministerio)
- **URL:** http://localhost:8080/ministerio/empresa-detalle.php?id=1 (una empresa con datos)
- **Que capturar:** Ficha completa con datos, metricas y acciones administrativas
- **Texto guia:** "La vista de detalle le permite al ministerio ver toda la informacion de una empresa, incluyendo sus metricas operativas y el historial de datos enviados."

### Screenshot 19 — Metricas de Empresa
- **URL:** http://localhost:8080/ministerio/empresa-metricas.php?id=1
- **Que capturar:** Graficos de evolucion de produccion, empleo, consumos
- **Texto guia:** "Las metricas de cada empresa muestran la evolucion en el tiempo de produccion, empleo y consumos. Ideal para el seguimiento periodico."

### Screenshot 20 — Formularios Recibidos
- **URL:** http://localhost:8080/ministerio/formularios.php
- **Que capturar:** Tabla de formularios enviados por empresas con estado y acciones (aprobar/rechazar)
- **Texto guia:** "El ministerio revisa los formularios de datos que envian las empresas y puede aprobarlos o rechazarlos con observaciones."

### Screenshot 21 — Formularios Dinamicos (creacion)
- **URL:** http://localhost:8080/ministerio/formularios-dinamicos.php
- **Que capturar:** Lista de formularios personalizados creados
- **Texto guia:** "El ministerio puede crear formularios personalizados con diferentes tipos de preguntas y asignarlos a las empresas. Esto permite recolectar informacion especifica sin necesidad de desarrollo."

### Screenshot 22 — Editor de Formulario Dinamico
- **URL:** http://localhost:8080/ministerio/formulario-nuevo.php (o editar uno existente)
- **Que capturar:** El editor con campos arrastrables, tipos de pregunta
- **Texto guia:** "El editor permite agregar preguntas de texto, numericas, opciones multiples, fecha, etc. Se pueden reordenar y configurar como obligatorias."

### Screenshot 23 — Publicaciones (moderacion)
- **URL:** http://localhost:8080/ministerio/publicaciones.php
- **Que capturar:** Lista de publicaciones con acciones de aprobar/rechazar
- **Texto guia:** "Las noticias propuestas por las empresas pasan por este panel de moderacion. El ministerio aprueba, rechaza o edita antes de hacerlas publicas."

### Screenshot 24 — Graficos y Reportes
- **URL:** http://localhost:8080/ministerio/graficos.php
- **Que capturar:** Graficos agregados del parque (produccion total, empleo, consumos)
- **Texto guia:** "Los graficos agregados muestran la evolucion general del parque industrial: empleo total, produccion, consumo de energia y otros indicadores clave."

### Screenshot 25 — Exportar Datos
- **URL:** http://localhost:8080/ministerio/exportar.php
- **Que capturar:** Opciones de exportacion
- **Texto guia:** "Todos los datos se pueden exportar para reportes externos."

### Screenshot 26 — Centro de Comunicaciones (Ministerio)
- **URL:** http://localhost:8080/ministerio/comunicaciones.php
- **Que capturar:** Bandeja de mensajes con vista de todas las conversaciones con empresas
- **Texto guia:** "El centro de comunicaciones del ministerio muestra todas las conversaciones con las empresas. Se pueden enviar mensajes individuales o usar plantillas predefinidas para comunicaciones masivas."

### Screenshot 27 — Plantillas de Mensajes
- **URL:** http://localhost:8080/ministerio/plantillas.php
- **Que capturar:** Lista de plantillas de mensaje
- **Texto guia:** "Las plantillas permiten estandarizar comunicaciones frecuentes: recordatorios de formularios, avisos de vencimiento, etc."

### Screenshot 28 — Gestion de Lotes
- **URL:** http://localhost:8080/ministerio/lotes.php
- **Que capturar:** Mapa con lotes del parque industrial
- **Texto guia:** "El modulo de lotes permite gestionar la distribucion espacial del parque, asignar lotes a empresas y visualizar la ocupacion en el mapa."

### Screenshot 29 — Banners del Home
- **URL:** http://localhost:8080/ministerio/banners.php
- **Que capturar:** Gestion de banners del carrusel de la pagina principal
- **Texto guia:** "El ministerio puede gestionar los banners del carrusel de la pagina principal: subir imagenes, cambiar textos, reordenar y activar/desactivar."

### Screenshot 30 — Configuracion del Sitio Publico
- **URL:** http://localhost:8080/ministerio/sitio-publico.php
- **Que capturar:** Editor de textos y contenido del sitio publico
- **Texto guia:** "Desde aca se editan los textos de las secciones del sitio publico: titulos, descripciones, datos de impacto. Sin necesidad de tocar codigo."

### Screenshot 31 — Solicitudes de Proyecto
- **URL:** http://localhost:8080/ministerio/solicitudes-proyecto.php
- **Que capturar:** Tabla de solicitudes de ingreso al parque
- **Texto guia:** "Cuando una empresa completa el formulario de 'Presentar Proyecto' en el sitio, la solicitud aparece aca para que el ministerio la evalúe."

---

## BLOQUE 4 — SEGURIDAD Y EXTRAS (cierre tecnico)

### Screenshot 32 — Recuperar Contrasena
- **URL:** http://localhost:8080/recuperar.php
- **Que capturar:** Formulario de recuperacion
- **Texto guia:** "El sistema incluye recuperacion de contrasena por email para que los usuarios no dependan del soporte tecnico."

### Screenshot 33 — Notificaciones (ministerio)
- **URL:** http://localhost:8080/ministerio/notificaciones.php
- **Que capturar:** Panel de notificaciones
- **Texto guia:** "El sistema de notificaciones mantiene informados a todos los actores sobre acciones pendientes y cambios relevantes."

---

## ORDEN DE CAPTURA RESUMIDO

| #  | Pagina | URL | Rol |
|----|--------|-----|-----|
| 01 | Home (arriba) | / | Publico |
| 02 | Home (abajo) | / (scroll) | Publico |
| 03 | Directorio empresas | /empresas.php | Publico |
| 04 | Ficha empresa | /empresa.php?id=1 | Publico |
| 05 | Mapa interactivo | /mapa.php | Publico |
| 06 | Estadisticas | /estadisticas.php | Publico |
| 07 | Noticias | /noticias.php | Publico |
| 08 | Presentar proyecto | /presentar-proyecto.php | Publico |
| 09 | Login | /login.php | - |
| 10 | Dashboard empresa | /empresa/dashboard.php | Empresa |
| 11 | Perfil empresa | /empresa/perfil.php | Empresa |
| 12 | Datos periodicos | /empresa/mis-datos.php | Empresa |
| 13 | Formularios dinamicos | /empresa/formularios.php | Empresa |
| 14 | Publicaciones | /empresa/publicaciones.php | Empresa |
| 15 | Comunicaciones | /empresa/comunicaciones.php | Empresa |
| 16 | Dashboard ministerio | /ministerio/dashboard.php | Ministerio |
| 17 | Gestion empresas | /ministerio/empresas.php | Ministerio |
| 18 | Detalle empresa | /ministerio/empresa-detalle.php?id=1 | Ministerio |
| 19 | Metricas empresa | /ministerio/empresa-metricas.php?id=1 | Ministerio |
| 20 | Formularios recibidos | /ministerio/formularios.php | Ministerio |
| 21 | Formularios dinamicos | /ministerio/formularios-dinamicos.php | Ministerio |
| 22 | Editor formulario | /ministerio/formulario-nuevo.php | Ministerio |
| 23 | Publicaciones (mod.) | /ministerio/publicaciones.php | Ministerio |
| 24 | Graficos/reportes | /ministerio/graficos.php | Ministerio |
| 25 | Exportar datos | /ministerio/exportar.php | Ministerio |
| 26 | Comunicaciones | /ministerio/comunicaciones.php | Ministerio |
| 27 | Plantillas mensajes | /ministerio/plantillas.php | Ministerio |
| 28 | Gestion lotes | /ministerio/lotes.php | Ministerio |
| 29 | Banners home | /ministerio/banners.php | Ministerio |
| 30 | Config sitio publico | /ministerio/sitio-publico.php | Ministerio |
| 31 | Solicitudes proyecto | /ministerio/solicitudes-proyecto.php | Ministerio |
| 32 | Recuperar contrasena | /recuperar.php | Publico |
| 33 | Notificaciones | /ministerio/notificaciones.php | Ministerio |

---

## TIPS PARA EL VIDEO CON NOTEBOOKLM / GEMINI

1. **Subir este documento como fuente** junto con los screenshots para que la IA arme el guion hablado
2. **Narrativa sugerida en 3 actos:**
   - Acto 1 (Publico): "Asi se ve el parque industrial para cualquier ciudadano o empresa interesada"
   - Acto 2 (Empresa): "Asi trabajan las empresas del parque, de forma autonoma y digital"
   - Acto 3 (Ministerio): "Asi el ministerio administra, controla y toma decisiones basadas en datos"
3. **Frase de cierre sugerida:** "Un sistema 100% web, sin instalacion, que digitaliza completamente la gestion del Parque Industrial de Catamarca"
4. **Duracion estimada:** 5-8 minutos (15-20 seg por screenshot)

# Verificación de archivos técnicos originales

Revisión de los archivos recibidos para consolidar el repositorio. Se inspeccionaron los contenidos sin ejecutar los scripts ni reproducir las auditorías en las máquinas virtuales. Los originales se conservan byte a byte; las rutas se normalizaron para GitHub. Este anexo complementa el informe técnico y prevalece sobre las afirmaciones anteriores acerca de archivos pendientes de incorporar.

## Inventario y fuentes

| Componente | Archivos comprobados | Acceso |
|---|---:|---|
| Windows Server | 20 | [Exportaciones GPO](../windows/GPO/), [reportes](../windows/Reportes/), [scripts](../windows/Scripts/) |
| Ubuntu | 17 | [Configuraciones](../ubuntu/Configuraciones/), [reportes](../ubuntu/Reportes/), [scripts](../ubuntu/Scripts/), [CIS-CAT](../ubuntu/CIS-CAT/), [Docker](../ubuntu/Docker/) |
| PingCastle | 2 | [Informe HTML y XML finales](../auditorias/pingcastle/final/) |
| Policy Analyzer | 4 | [Baseline y tres estados](../auditorias/policy-analyzer/) |
| Total | 43 | [Inventario SHA-256](Inventario-SHA256.txt) |

## Windows y Linux

- Los tres respaldos GPO identifican Default Domain Policy, Default Domain Controllers Policy y GPO_Esclusa_Seguridad_DC. La exportación de derechos confirma los tres derechos seleccionados restringidos al grupo Administradores. No se ha probado una restauración de GPO; la presencia de los archivos no equivale a una restauración verificada.
- [Get-PrivilegedReport.ps1](../windows/Scripts/Get-PrivilegedReport.ps1) consulta nueve grupos y cuentas habilitadas con criterio de inactividad de 90 días. Los dos informes no detectan cuentas inactivas con ese criterio. GG_AdminTI contiene ricardo.admin, sin afirmar que sea administrador del dominio. [La tarea XML](../windows/Scripts/Tarea_Auditoria.xml) confirma SYSTEM, lunes a las 09:00 y StartWhenAvailable.
- [audit-sudo.sh](../ubuntu/Scripts/audit-sudo.sh) revisa grupos, sudo, lastlog y SSH. Hay seis reportes: el primero no acredita el final completo; los cinco posteriores contienen el marcador de fin del reporte. El cron original confirma lunes a las 09:00. El archivo sudoers del proyecto configura el registro y los permisos por grupo; use_pty aparece como configuración efectiva en los reportes, no como línea explícita en ese archivo. El estado SSH final confirma clave obligatoria y root deshabilitado.
- [Docker Compose](../ubuntu/Docker/compose.yaml), [Dockerfile](../ubuntu/Docker/Dockerfile) y [aplicación](../ubuntu/Docker/app.py) confirman UID/GID 10001, raíz solo lectura, capacidades eliminadas, no-new-privileges y SQLite persistente. No se adjunta la base de datos ni el directorio de datos; para una nueva instalación debe prepararse un directorio escribible para el UID/GID del servicio. Es un prototipo de laboratorio, no una aplicación autenticada o con TLS.

## PingCastle

El XML original recibido confirma versión 4.1.2.0, modo normal no privilegiado, riesgo global 50, objetos obsoletos 30, privilegios 40, relaciones de confianza 0 y anomalías 50. El resultado conserva A-AuditDC con 10 puntos; la regla relacionada con Spooler ya no aparece. Esto es coherente con la mejora observada tras desactivar Spooler, pero no acredita por sí solo una comparación detallada de todas las reglas anteriores. El ZIP únicamente trae la pareja HTML/XML final; las puntuaciones inicial e intermedia se documentan con las evidencias y la bitácora disponibles. No se inventaron informes ausentes.

## Policy Analyzer

Los cuatro XML nativos contienen 166 elementos cada uno. Los estados efectivos contienen 21, 46 y 52 valores EvalResult=True respectivamente (145, 120 y 114 False). Es el resultado registrado en los archivos, no una certificación de cumplimiento; la cobertura inicial contiene valores no encontrados. Entre las dos últimas evaluaciones los seis controles seleccionados cambian de False a True. En particular, el valor de administración de grupos de seguridad es 1 (aciertos) según la baseline; no se debe confundir con la auditoría de usuarios (3, aciertos y errores).

## CIS-CAT: comparación por control

Ambos informes válidos corresponden a Ubuntu 24.04 LTS v2.0.0, Level 1 - Workstation, con 235 controles puntuados y 12 manuales. Se conserva además el informe 0/0 del 30 de noviembre, excluido de las comparaciones. El HTML válido inicial tiene 140 aprobados y 95 fallidos; el final tiene 138 y 97. La comparación de los 247 identificadores confirma 8 mejoras y 10 regresiones de resultado; no determina por sí sola la causa de cada cambio ni que todos correspondan a modificaciones deliberadas.

| Control | Descripción abreviada | Inicial | Final |
|---|---|---|---|
| 1.1.1.1 | cramfs | Fail | Pass |
| 1.1.1.2 | freevxfs | Fail | Pass |
| 1.1.1.3 | hfs | Fail | Pass |
| 1.1.1.4 | hfsplus | Fail | Pass |
| 1.1.1.5 | jffs2 | Fail | Pass |
| 1.6.5 | Aviso SSH | Pass | Fail |
| 3.3.1.8 | Redirecciones IPv4 | Fail | Pass |
| 5.1.1 | Permisos de sshd_config | Pass | Fail |
| 5.1.5 | Banner SSH | Pass | Fail |
| 5.1.7 | Intervalo y contador de actividad SSH | Pass | Fail |
| 5.1.8 | Reenvío SSH | Pass | Fail |
| 5.1.13 | Tiempo de gracia SSH | Pass | Fail |
| 5.1.15 | MAC de SSH | Pass | Fail |
| 5.1.16 | Máximo de intentos SSH | Pass | Fail |
| 5.1.17 | Máximo de conexiones iniciales SSH | Pass | Fail |
| 5.1.23 | Intercambio de claves poscuántico SSH | Fail | Pass |
| 5.2.3 | Archivo de registro sudo | Fail | Pass |
| 7.1.12 | Archivos/directorios sin propietario o grupo | Pass | Fail |

Los cinco módulos pasan a aprobado; también mejora el registro sudo y otros dos controles. La disminución neta de dos aprobados explica el 59 %. Quedan pendientes los diez resultados que regresaron y demás diferencias, sin modificar el laboratorio en esta fase documental.

## Confidencialidad y pendientes

Los reportes contienen nombres de cuenta, SID, direcciones del laboratorio, políticas y hallazgos. No se encontró un marcador de clave privada ni un atributo cpassword no vacío mediante una búsqueda textual básica; esto no garantiza ausencia de secretos, especialmente en imágenes o formatos binarios. Mantener el repositorio privado y revisar las capturas, informes y permisos antes de compartirlos. No publicar archivos de claves o credenciales. Posteriormente se confirmaron los nombres y roles, y se recibieron E67/E68: DC01 tiene línea base y hardening final; SRV-LNX01 tiene hardening final solamente. La validación cruzada con otro grupo y el video no están acreditados.

# Operación Esclusa

**Proyecto final | Seguridad de Sistemas Operativos**  
Técnico Superior en Ciberseguridad · Reto 1 · Logística Istmeña S.A.  
Grupo de reto 1 · Sección D-CS-3-2 · Diciembre de 2026

**Profesor:** Juan Pablo Zelayandia  
**Integrantes:** Miguel Gonzalez · Fabio Rodriguez · Aljasser Blackman

| Integrante | Rol principal |
|---|---|
| Miguel Gonzalez | Especialista Windows |
| Fabio Rodriguez | Arquitecto de infraestructura |
| Aljasser Blackman | Especialista Linux y automatización |

> Implementación de mínimo privilegio y control de acceso en una infraestructura Windows/Linux de laboratorio. La verificación se basa en operaciones autorizadas y rechazadas, registros y auditorías comparativas.

[Informe técnico en Word (12 páginas)](documentacion/Informe-tecnico-Operacion-Esclusa.docx) · [Resumen ejecutivo](documentacion/Resumen-ejecutivo.md) · [Matriz RBAC](documentacion/Matriz-RBAC.md) · [Arquitectura y Tiering](documentacion/Arquitectura-y-tiering.md) · [Catálogo de evidencias](evidencias/README.md) · [Guía de entrega](documentacion/Completar-repositorio.md) · [Verificación técnica de originales](documentacion/Verificacion-tecnica.md) · [Plan de validación cruzada](documentacion/Validacion-cruzada.md) · [Formato Word de validación cruzada](documentacion/Informe-validacion-cruzada.docx)

## Resultados principales

| Indicador | Resultado |
|---|---|
| PingCastle | 55 → 50 puntos de riesgo |
| Policy Analyzer | 6 controles seleccionados corregidos |
| CIS-CAT | 60% → 59%; 5 controles de módulos corregidos |
| Prueba de autorización | Acceso permitido por rol y rechazo de accesos no autorizados |
| Docker | UID 10001, servicio no privilegiado y persistencia verificada |
| Automatización | Reportes de PowerShell y Bash con ejecuciones de prueba |

## Índice
- [1. Caso, alcance y objetivos](#1-caso-alcance-y-objetivos)
- [2. Arquitectura y conectividad](#2-arquitectura-y-conectividad)
- [3. Diagnóstico inicial y riesgos](#3-diagnóstico-inicial-y-riesgos)
- [4. Gestión de identidades y RBAC](#4-gestión-de-identidades-y-rbac)
- [5. Políticas de grupo y baseline Windows](#5-políticas-de-grupo-y-baseline-windows)
- [6. Mínimo privilegio y autenticación en Ubuntu](#6-mínimo-privilegio-y-autenticación-en-ubuntu)
- [7. Servicio Docker Compose](#7-servicio-docker-compose)
- [8. Automatización y protección de registros](#8-automatización-y-protección-de-registros)
- [9. Validación del reto: accesos permitidos y rechazados](#9-validación-del-reto-accesos-permitidos-y-rechazados)
- [10. Remediaciones y comparación final](#10-remediaciones-y-comparación-final)
- [11. Mapeo de controles, política y limitaciones](#11-mapeo-de-controles-política-y-limitaciones)
- [12. Conclusiones, entrega y referencias](#12-conclusiones-entrega-y-referencias)

---

## 1. Caso, alcance y objetivos

### Contexto y pregunta esencial
Logística Istmeña S.A. es una organización ficticia que gestiona reservas de muelle. El caso del docente describe una crisis en la que una cuenta contable con privilegios excesivos permitió que un incidente afectara al sistema de reservas. También plantea reutilización de credenciales administrativas y acceso remoto de root por contraseña. Estos hechos corresponden al escenario narrativo, no a un incidente real reproducido en el laboratorio.

**Pregunta esencial:** ¿cómo limitar el impacto de una cuenta comprometida mediante identidades, permisos y mecanismos de auditoría?

El objetivo es implementar mínimo privilegio en una infraestructura híbrida Windows/Linux. Se trabaja con el enfoque ABR: involucrar (identificar el riesgo), investigar (diagnosticar y diseñar controles) y actuar (configurar, verificar y remediar).

### Objetivos específicos
1. Diagnosticar cuentas y privilegios mediante PingCastle y CIS-CAT Lite.
2. Organizar unidades y grupos por rol, separando cuentas administrativas y cotidianas.
3. Configurar contraseñas, bloqueo, UAC y derechos por GPO.
4. Restringir sudo por grupo, registrar su uso y proteger SSH.
5. Ejecutar la aplicación Docker Compose sin root.
6. Automatizar reportes de privilegios e inactividad en PowerShell y Bash.

**Alcance:** laboratorio local autorizado. No se ejecutaron ataques reales ni se expuso la aplicación deliberadamente a Internet. Las pruebas de autorización demuestran rechazo de operaciones concretas; no prueban imposibilidad absoluta de escalamiento.



---

## 2. Arquitectura y conectividad

Se utilizó VMware Workstation sobre Windows 11. DC01 aloja Active Directory y DNS; Ubuntu Desktop 24.04.4 LTS cumple la función de SRV-LNX01. El equipo físico se utilizó como estación de prueba con credenciales del dominio para SMB, sin incorporarlo al dominio.

| Equipo | Función | VMnet3 host-only | VMnet8 NAT |
|---|---|---|---|
| DC01 | AD DS, DNS, GPO | 192.168.50.10/24 | 192.168.67.129/24 |
| srv-6459-LNX | SSH, Docker, auditoría | 192.168.50.20/24 | 192.168.67.128/24 |
| Windows 11 físico | Cliente de prueba | 192.168.50.1/24 | No aplica |

NAT se destinó a conectividad externa para actualizaciones; la red host-only se utilizó para las pruebas internas. Las direcciones NAT observadas pueden variar. El diseño real usa una LAN host-only compartida, no los tres segmentos independientes propuestos en el documento docente; no se acredita segmentación completa por niveles ni estación WKS01 independiente.

La conectividad entre host y servidores fue verificada mediante ping sin pérdida en las pruebas registradas. DC01 se identifica dentro de `esclusa.test`. La instalación de DNS se realizó según la bitácora, pero las capturas E07–E10 no acreditan una prueba DNS específica (E07 repite un ping).

**Evidencias:** [E01](evidencias/01-red/E01-hostname-dc01.png), [E02](evidencias/01-red/E02-interfaces-ubuntu.png), [E03](evidencias/01-red/E03-ip-windows.png), [E04](evidencias/01-red/E04-ping-desde-host.png), [E05](evidencias/01-red/E05-ping-desde-ubuntu.png), [E06](evidencias/01-red/E06-ping-desde-dc01.png), [E08](evidencias/02-rbac/E08-dominio-esclusa.png). Véase el [diagrama de arquitectura](documentacion/Arquitectura-y-tiering.md).

![E04: Conectividad del host hacia ambos servidores; sin pérdida.](evidencias/01-red/E04-ping-desde-host.png)

*Figura E04. Conectividad del host hacia ambos servidores; sin pérdida.*

---

## 3. Diagnóstico inicial y riesgos

PingCastle 4.1.2.0 registró 55/100 de riesgo inicial del dominio: objetos obsoletos 40, cuentas privilegiadas 40, relaciones de confianza 0 y anomalías 55. Su puntuación global es el máximo de los cuatro indicadores, no un porcentaje de cumplimiento. El modelo de riesgos orientó la priorización.

CIS-CAT Lite no ofrecía el benchmark de Windows Server 2022 en la instalación utilizada. Para Windows se emplearon PingCastle y la línea base del Microsoft Security Compliance Toolkit (SCT) comparada mediante Policy Analyzer. En Ubuntu se registraron 140 aprobados de 235 evaluados, 95 fallidos y 12 manuales (60% mostrado). La comparación con la línea base Windows mostró diferencias de UAC, auditoría y otras opciones.

| Riesgo | Prioridad cualitativa | Tratamiento adoptado |
|---|---|---|
| Cuenta ordinaria con privilegios administrativos | Alta | Roles, separación de cuentas y ACL |
| Acceso remoto con credenciales débiles | Alta | SSH por clave; root y contraseña deshabilitados |
| Ejecución de servicios con root | Alta | Usuario Docker dedicado y restricciones |
| Falta de trazabilidad de accesos | Alta | Auditoría SMB, sudo, SSH y reportes |
| Configuración de sistema desviada de baseline | Media/alta | Comparación, remediación selectiva y nueva evaluación |

La matriz es una priorización cualitativa del caso, no una medición cuantitativa de probabilidad. **Evidencias:** [E11](evidencias/03-auditorias/E11-pingcastle-inicial.png), [E12](evidencias/03-auditorias/E12-modelo-riesgos-pingcastle.png), [E13](evidencias/03-auditorias/E13-cis-cat-limitacion-windows.png), [E14](evidencias/03-auditorias/E14-cis-cat-inicial.png), [E22](evidencias/03-auditorias/E22-policy-analyzer-inicial.png).

![E11: PingCastle inicial: riesgo 55/100.](evidencias/03-auditorias/E11-pingcastle-inicial.png)

*Figura E11. PingCastle inicial: riesgo 55/100.*


![E14: Ubuntu: 140 aprobados, 95 fallidos, 12 manuales; 60%.](evidencias/03-auditorias/E14-cis-cat-inicial.png)

*Figura E14. Ubuntu: 140 aprobados, 95 fallidos, 12 manuales; 60%.*

---

## 4. Gestión de identidades y RBAC

Se crearon las OU AdministracionTI, Tecnologia, Contabilidad y Operaciones, además de Domain Controllers. Las cuatro cuentas de trabajo se mantienen habilitadas. El administrador integrado se reserva para funciones de identidad; la cuenta Invitado está deshabilitada. La cuenta técnica krbtgt aparece deshabilitada en la consulta y no debe tratarse como usuario humano inactivo.

| Cuenta | Grupo | Función / permiso comprobado |
|---|---|---|
| ricardo.admin | GG_AdminTI | Cuenta administrativa separada; grupo destinado a delegación |
| ricardo | GG_TI | Lectura y ejecución en Tecnología (NTFS); lectura SMB |
| auxiliar.contable | GG_Contabilidad | Modificación en Contabilidad; cambio SMB |
| operador | GG_Operaciones | Modificación en Operaciones; cambio SMB |

La membresía final se verifica de manera inequívoca en E63. E17 muestra la selección de GG_AdminTI en el asistente de delegación; el alcance exacto de derechos delegados no se acredita con esa captura y no se afirma que ricardo.admin sea Domain Admin. E37/E38 muestran al Administrador integrado en grupos privilegiados y a ricardo.admin en GG_AdminTI.

Las ACL NTFS de las carpetas bajo `C:\Esclusa` asignan control total a Administradores y SYSTEM, y los permisos específicos a cada grupo. SMB asigna Full a Administradores y Change/Read según rol. La combinación de ambas capas limita el acceso efectivo. Las cuentas administrativas y cotidianas no deben intercambiarse.

**Evidencias:** [E15](evidencias/02-rbac/E15-grupos-usuarios.png), [E16](evidencias/02-rbac/E16-acl-ntfs.png), [E17](evidencias/02-rbac/E17-delegacion-admin-ti.png), [E37](evidencias/07-automatizacion/E37-reporte-privilegios-windows.png), [E38](evidencias/07-automatizacion/E38-cuentas-inactivas-windows.png), [E49](evidencias/08-validacion/E49-recursos-compartidos.png), [E54](evidencias/08-validacion/E54-grupos-efectivos-auxiliar.png), [E63](evidencias/02-rbac/E63-matriz-grupos-final.png). [Matriz RBAC completa](documentacion/Matriz-RBAC.md).

![E63: Correspondencia inequívoca de cuatro usuarios y grupos RBAC.](evidencias/02-rbac/E63-matriz-grupos-final.png)

*Figura E63. Correspondencia inequívoca de cuatro usuarios y grupos RBAC.*

---

## 5. Políticas de grupo y baseline Windows

Se configuró la GPO `GPO_Esclusa_Seguridad_DC` y la política de dominio. `gpresult` confirma las GPO aplicadas en DC01. Se verificaron tres derechos administrativos mediante exportación de seguridad.

| Parámetro | Valor aplicado |
|---|---|
| Longitud mínima / historial | 14 caracteres / 24 contraseñas |
| Complejidad / cifrado reversible | Habilitada / deshabilitado |
| Vigencia máxima / mínima | 0 (sin caducidad periódica) / 1 día |
| Bloqueo de cuenta | 10 intentos; duración y ventana de 15 minutos |
| UAC | Habilitado; escritorio seguro; elevación estándar rechazada |
| Derechos | SeDebugPrivilege, SeMachineAccountPrivilege, SeShutdownPrivilege: Administradores (S-1-5-32-544) |

**Alineación parcial con NIST SP 800-63B-4:** la ausencia de renovación periódica y la limitación de intentos son coherentes con la orientación de la publicación. Sin embargo, la versión vigente establece 15 caracteres cuando la contraseña es el único factor y no admite reglas obligatorias de composición. Los valores implementados (14 y complejidad) se conservan como resultados reales del laboratorio, no como cumplimiento íntegro de NIST. Tampoco se acreditó una lista de contraseñas comprometidas. Se recomienda revisar estos puntos en una siguiente iteración.

La baseline SCT de Windows Server 2022 se utilizó para comparar el estado efectivo en Policy Analyzer (166 elementos). No se importó indiscriminadamente toda la baseline: se aplicaron controles seleccionados y se conservaron las diferencias restantes como pendientes.

**Evidencias:** [E18](evidencias/04-gpo/E18-politica-contrasenas.png), [E19](evidencias/04-gpo/E19-bloqueo-cuentas.png), [E20](evidencias/04-gpo/E20-uac.png), [E21](evidencias/04-gpo/E21-derechos-usuario.png), [E22](evidencias/03-auditorias/E22-policy-analyzer-inicial.png), [E23](evidencias/04-gpo/E23-politica-dominio-efectiva.png), [E24](evidencias/04-gpo/E24-gpresult.png), [E25](evidencias/04-gpo/E25-respaldo-gpo-inicial.png), [E26](evidencias/04-gpo/E26-derechos-efectivos.png), [E62](evidencias/09-entregables/E62-gpo-final.png).

![E23: Consulta de política efectiva de contraseña y bloqueo.](evidencias/04-gpo/E23-politica-dominio-efectiva.png)

*Figura E23. Consulta de política efectiva de contraseña y bloqueo.*

---

## 6. Mínimo privilegio y autenticación en Ubuntu

Ubuntu utiliza dos grupos locales: `esclusa_admin` para `usradmin-lnx` y `esclusa_operadores` para `operador-lnx`. La cuenta administrativa también pertenece a sudo. Las reglas se almacenan en `/etc/sudoers.d/esclusa`, con propietario root y modo 0440. Se validó la sintaxis mediante visudo y se habilitaron `use_pty` y `logfile=/var/log/sudo-esclusa.log`.

El operador únicamente tiene autorización para consultar el estado de cron con el comando permitido. En la prueba controlada la consulta funcionó, mientras que la solicitud de ejecutar `id` como root fue rechazada. El registro recoge `command not allowed`; por tanto, se verificó un límite efectivo de privilegios, no solo una configuración declarada.

SSH se configuró en `/etc/ssh/sshd_config.d/00-esclusa.conf`. El estado efectivo muestra:

| Directiva | Valor |
|---|---|
| PermitRootLogin | no |
| PubkeyAuthentication | yes |
| PasswordAuthentication | no |
| KbdInteractiveAuthentication | no |
| AuthenticationMethods | publickey |

Se validó acceso legítimo con clave Ed25519 y rechazo de autenticación por contraseña. El journal conserva accesos por contraseña anteriores al cambio y accesos posteriores por clave: no deben confundirse los registros históricos con el estado final.

**Evidencias:** [E27](evidencias/05-linux/E27-sudo-permitido-denegado.png), [E28](evidencias/05-linux/E28-registro-sudo.png), [E29](evidencias/05-linux/E29-ssh-configuracion.png), [E30](evidencias/05-linux/E30-ssh-contrasena-denegada.png), [E31](evidencias/05-linux/E31-ssh-clave-permitida.png), [E32](evidencias/05-linux/E32-registro-ssh.png), [E40](evidencias/07-automatizacion/E40-auditoria-linux.png), [E41](evidencias/07-automatizacion/E41-auditoria-linux-resultados.png). La clave privada y su frase de protección no forman parte de la entrega.

![E27: Operador consulta cron y recibe rechazo al solicitar id como root.](evidencias/05-linux/E27-sudo-permitido-denegado.png)

*Figura E27. Operador consulta cron y recibe rechazo al solicitar id como root.*


![E29: Configuración efectiva de SSH: clave obligatoria y root prohibido.](evidencias/05-linux/E29-ssh-configuracion.png)

*Figura E29. Configuración efectiva de SSH: clave obligatoria y root prohibido.*

---

## 7. Servicio Docker Compose

Se implementó una aplicación web de ejemplo para reservas de aulas, adaptada al servicio de reservas del caso. El prototipo usa Python y SQLite, no un motor de base de datos separado. Se ejecuta en un contenedor sobre Ubuntu y se accede desde el host mediante HTTP en `192.168.50.20:8080`.

| Control | Resultado observado |
|---|---|
| Identidad del proceso | appuser, UID/GID 10001 |
| Modo privilegiado | false |
| Sistema raíz de archivos | Solo lectura |
| Capacidades Linux | ALL eliminadas |
| Elevación adicional | no-new-privileges:true |
| Persistencia | Directorio de datos montado; reservas conservadas tras recreación |

Se comprobó la aplicación, el usuario del proceso y la configuración de seguridad mediante Docker Compose e inspect. Se recreó el contenedor y se verificó que los registros de prueba seguían disponibles. Los archivos `app.py`, `Dockerfile` y `compose.yaml` fueron recopilados en la máquina virtual; E66 confirma su existencia y el contenedor activo.

No se afirma que el prototipo tenga TLS, autenticación de aplicación o controles completos de producción: la interfaz muestra HTTP sin cifrar y se limita al laboratorio. No se incluye la base de datos de ejemplo en este paquete documental.

**Evidencias:** [E33](evidencias/06-docker/E33-aplicacion-reservas.png), [E34](evidencias/06-docker/E34-contenedor-no-root.png), [E35](evidencias/06-docker/E35-recreacion-contenedor.png), [E36](evidencias/06-docker/E36-persistencia.png), [E66](evidencias/09-entregables/E66-archivos-docker.png).

![E34: UID 10001; no privilegiado, solo lectura, capacidades eliminadas.](evidencias/06-docker/E34-contenedor-no-root.png)

*Figura E34. UID 10001; no privilegiado, solo lectura, capacidades eliminadas.*


![E36: Registros conservados después de recrear el contenedor.](evidencias/06-docker/E36-persistencia.png)

*Figura E36. Registros conservados después de recrear el contenedor.*

---

## 8. Automatización y protección de registros

### Windows Server
`Get-PrivilegedReport.ps1` consulta grupos privilegiados de AD (incluido GG_AdminTI) y cuentas habilitadas con inactividad superior a 90 días según el criterio del script. Genera reportes de texto fechados en `C:\Esclusa\Reportes`. Los reportes observados no encontraron cuentas inactivas en ese período; el dominio es reciente. Las ACL de Scripts y Reportes se limitaron a Administradores y SYSTEM.

La tarea `Esclusa_Auditoria_Semanal` se programó para lunes a las 09:00 bajo SYSTEM. Se validó una ejecución de prueba y se generó un reporte el 8 de diciembre a las 21:28:32 (hora de DC01). La exportación XML se conservó en la entrega Windows.

### Ubuntu
`/usr/local/sbin/audit-sudo.sh` revisa grupos, sintaxis de sudoers, permisos efectivos, actividad sudo, lastlog y configuración SSH. Los informes se almacenan en `/var/log/esclusa` con acceso restringido. El operador aparece sin inicio registrado en lastlog, pero eso no demuestra inactividad real: sus pruebas con sudo están registradas. Cron se configuró para lunes a las 09:00 (`0 9 * * 1`). Se hizo una ejecución temporal de prueba, se comprobó el reporte completo y se restauró la frecuencia semanal.

La programación de cron requiere que Ubuntu esté encendido a la hora prevista. En una siguiente fase se podría evaluar un temporizador persistente. Los relojes de las VMs no coinciden necesariamente con la hora del host.

**Evidencias:** [E37](evidencias/07-automatizacion/E37-reporte-privilegios-windows.png), [E38](evidencias/07-automatizacion/E38-cuentas-inactivas-windows.png), [E40](evidencias/07-automatizacion/E40-auditoria-linux.png), [E41](evidencias/07-automatizacion/E41-auditoria-linux-resultados.png), [E42](evidencias/07-automatizacion/E42-reportes-linux-generados.png), [E43](evidencias/07-automatizacion/E43-cron-semanal.png), [E44](evidencias/07-automatizacion/E44-cron-prueba.png), [E45](evidencias/07-automatizacion/E45-cron-verificacion-final.png), [E46](evidencias/07-automatizacion/E46-acl-scripts-windows.png), [E47](evidencias/07-automatizacion/E47-reporte-automatico-windows.png), [E48](evidencias/07-automatizacion/E48-reporte-automatico-windows-fin.png), [E64](evidencias/09-entregables/E64-archivos-windows.png), [E65](evidencias/09-entregables/E65-archivos-ubuntu.png).

![E45: Registro cron, horario semanal restaurado y reporte completo.](evidencias/07-automatizacion/E45-cron-verificacion-final.png)

*Figura E45. Registro cron, horario semanal restaurado y reporte completo.*

---

## 9. Validación del reto: accesos permitidos y rechazados

La prueba se realizó con una cuenta estándar de dominio y una cuenta operadora local de Ubuntu en el laboratorio propio. Se utilizaron operaciones legítimas de comprobación de permisos, no explotación de vulnerabilidades.

| Prueba | Resultado esperado | Resultado observado |
|---|---|---|
| Auxiliar contable: crear archivo en Contabilidad | Permitido | Permitido (E50) |
| Auxiliar contable: acceder a Operaciones y Tecnología | Rechazado | Rechazado (E51) |
| Auxiliar contable: acceder a C$ | Rechazado | Rechazado (E51/E52) |
| Operador Linux: consulta de cron | Permitido | Permitido (E27) |
| Operador Linux: id como root | Rechazado | Rechazado (E27/E28) |
| SSH por contraseña / por clave | Rechazo / acceso | Rechazo / acceso (E30/E31) |

En Windows, la conexión SMB se realizó explícitamente con `ESCLUSA\auxiliar.contable`. Se creó `Prueba_RBAC.txt` en Contabilidad. Los recursos no autorizados devolvieron acceso denegado. La consulta de grupos de autorización no mostró pertenencia administrativa. Security registró eventos 5140 y 5145 asociados a los accesos; el resumen presenta cinco éxitos y cuatro errores.

Estas comprobaciones responden al caso de privilegios excesivos: la cuenta estándar no obtuvo acceso a los recursos administrativos ensayados. La prueba no acredita una elevación local UAC efectivamente intentada ni una revisión exhaustiva de todas las vías de escalamiento. No sustituye la validación cruzada de otro grupo, que está pendiente. Se preparó el [plan y formato de registro](documentacion/Validacion-cruzada.md) para completarlo con resultados reales.

**Evidencias:** [E27](evidencias/05-linux/E27-sudo-permitido-denegado.png), [E28](evidencias/05-linux/E28-registro-sudo.png), [E30](evidencias/05-linux/E30-ssh-contrasena-denegada.png), [E31](evidencias/05-linux/E31-ssh-clave-permitida.png), [E49](evidencias/08-validacion/E49-recursos-compartidos.png), [E50](evidencias/08-validacion/E50-acceso-permitido.png), [E51](evidencias/08-validacion/E51-acceso-denegado.png), [E52](evidencias/08-validacion/E52-evento-denegado.png), [E53](evidencias/08-validacion/E53-resumen-eventos.png), [E54](evidencias/08-validacion/E54-grupos-efectivos-auxiliar.png).

![E50: Auxiliar contable crea archivo en su recurso autorizado.](evidencias/08-validacion/E50-acceso-permitido.png)

*Figura E50. Auxiliar contable crea archivo en su recurso autorizado.*


![E51: Acceso rechazado a Operaciones, Tecnología y C$.](evidencias/08-validacion/E51-acceso-denegado.png)

*Figura E51. Acceso rechazado a Operaciones, Tecnología y C$.*


![E53: Nueve eventos: cinco éxitos y cuatro errores.](evidencias/08-validacion/E53-resumen-eventos.png)

*Figura E53. Nueve eventos: cinco éxitos y cuatro errores.*

---

## 10. Remediaciones y comparación final

| Herramienta / indicador | Inicial | Final | Variación |
|---|---:|---:|---:|
| PingCastle (riesgo; menor es mejor) | 55/100 | 50/100 | -5 puntos |
| Objetos obsoletos | 40 | 30 | -10 puntos |
| Cuentas privilegiadas | 40 | 40 | Sin cambio |
| Confianza | 0 | 0 | Sin cambio |
| Anomalías | 55 | 50 | -5 puntos |
| CIS-CAT (cumplimiento) | 60% | 59% | -1 punto porcentual |
| CIS-CAT aprobados / fallidos | 140 / 95 | 138 / 97 | -2 / +2 |
| CIS-CAT manuales | 12 | 12 | Sin cambio |
| Policy Analyzer: controles seleccionados | 6 discrepancias | 6 coincidencias | 6 corregidos |

PingCastle registró 60/100 en una ejecución intermedia según la bitácora (no hay captura de ese resultado en el ZIP). Se deshabilitó Spooler en DC01 y se añadieron políticas de auditoría de autenticación, cuentas de equipo, DPAPI y Kerberos. El riesgo final fue 50. El XML final confirma que A-AuditDC continúa con 10 puntos y que la regla relacionada con Spooler ya no aparece. Solo se recibió la pareja HTML/XML final; las cifras anteriores se respaldan con capturas y bitácora.

En Policy Analyzer se corrigieron seis controles seleccionados: bloqueo de cuenta (errores), pertenencia a grupos (aciertos), inicio de sesión (aciertos y errores), inicio especial (aciertos), administración de cuentas de usuario (aciertos y errores) y de grupos de seguridad (aciertos). Los archivos nativos registran 46 coincidencias antes de estas seis correcciones y 52 después, sobre 166 elementos; persisten 114 resultados False. No constituye una certificación de cumplimiento. Se conservaron los archivos nativos de comparación.

En Ubuntu los módulos cramfs, freevxfs, hfs, hfsplus y jffs2 no estaban en uso y fueron restringidos. CIS-CAT confirmó los cinco controles en Pass. A pesar de ello, el total de aprobados disminuyó en dos. Al comparar los HTML válidos por identificador, ocho controles pasan de Fail a Pass y diez de Pass a Fail; el saldo explica la disminución de dos aprobados. Los perfiles coinciden. El [anexo de verificación](documentacion/Verificacion-tecnica.md) contiene el detalle de cambios y sus límites. Los reportes 0/0 de una ejecución inválida no se consideran resultados válidos. No se alcanzó una mejora global de cumplimiento CIS.

**Evidencias:** [E11](evidencias/03-auditorias/E11-pingcastle-inicial.png), [E14](evidencias/03-auditorias/E14-cis-cat-inicial.png), [E55](evidencias/03-auditorias/E55-policy-analyzer-antes.png), [E56](evidencias/03-auditorias/E56-policy-analyzer-despues.png), [E57](evidencias/03-auditorias/E57-spooler-deshabilitado.png), [E58](evidencias/03-auditorias/E58-pingcastle-final.png), [E59](evidencias/03-auditorias/E59-modulos-cis-cat.png), [E60](evidencias/03-auditorias/E60-modulos-cis-cat-aprobados.png), [E61](evidencias/03-auditorias/E61-cis-cat-final.png).

![E56: Comparación posterior: seis controles seleccionados coinciden; quedan diferencias.](evidencias/03-auditorias/E56-policy-analyzer-despues.png)

*Figura E56. Comparación posterior: seis controles seleccionados coinciden; quedan diferencias.*


![E58: Riesgo final 50/100; anomalías 50, objetos obsoletos 30, privilegios 40, confianza 0.](evidencias/03-auditorias/E58-pingcastle-final.png)

*Figura E58. Riesgo final 50/100; anomalías 50, objetos obsoletos 30, privilegios 40, confianza 0.*


![E60: Cinco controles de módulos pasan a Pass.](evidencias/03-auditorias/E60-modulos-cis-cat-aprobados.png)

*Figura E60. Cinco controles de módulos pasan a Pass.*


![E61: 138 aprobados, 97 fallidos, 12 manuales; 59%.](evidencias/03-auditorias/E61-cis-cat-final.png)

*Figura E61. 138 aprobados, 97 fallidos, 12 manuales; 59%.*

---

## 11. Mapeo de controles, política y limitaciones

| Marco / control | Aplicación en el laboratorio | Evidencia |
|---|---|---|
| NIST AC-2 | Gestión de cuentas, roles y revisión de inactividad | [E38](evidencias/07-automatizacion/E38-cuentas-inactivas-windows.png), [E63](evidencias/02-rbac/E63-matriz-grupos-final.png) |
| NIST AC-3 / AC-6 | ACL, grupos, sudo restringido y Docker no root | [E16](evidencias/02-rbac/E16-acl-ntfs.png), [E27](evidencias/05-linux/E27-sudo-permitido-denegado.png), [E34](evidencias/06-docker/E34-contenedor-no-root.png), [E51](evidencias/08-validacion/E51-acceso-denegado.png) |
| NIST AC-7 / IA-5 | Bloqueo, política de contraseñas y SSH por clave | [E19](evidencias/04-gpo/E19-bloqueo-cuentas.png), [E23](evidencias/04-gpo/E23-politica-dominio-efectiva.png), [E29](evidencias/05-linux/E29-ssh-configuracion.png), [E30](evidencias/05-linux/E30-ssh-contrasena-denegada.png) |
| NIST AU-2 / AU-6 | Registro y revisión de actividades; reportes periódicos | [E28](evidencias/05-linux/E28-registro-sudo.png), [E45](evidencias/07-automatizacion/E45-cron-verificacion-final.png), [E52](evidencias/08-validacion/E52-evento-denegado.png), [E53](evidencias/08-validacion/E53-resumen-eventos.png) |
| NIST CM-6 / CIS Ubuntu 1.1.1.1–1.1.1.5 | Restricciones de módulos y evaluación de baseline | [E55](evidencias/03-auditorias/E55-policy-analyzer-antes.png), [E56](evidencias/03-auditorias/E56-policy-analyzer-despues.png), [E59](evidencias/03-auditorias/E59-modulos-cis-cat.png), [E60](evidencias/03-auditorias/E60-modulos-cis-cat-aprobados.png) |
| ATT&CK T1078 (cuentas válidas) | Limitar impacto de credenciales legítimas comprometidas | [E50](evidencias/08-validacion/E50-acceso-permitido.png), [E51](evidencias/08-validacion/E51-acceso-denegado.png), [E54](evidencias/08-validacion/E54-grupos-efectivos-auxiliar.png) |
| ATT&CK T1548 (abuso de mecanismos de elevación) | Sudo y UAC restringidos; prueba de sudo | [E20](evidencias/04-gpo/E20-uac.png), [E27](evidencias/05-linux/E27-sudo-permitido-denegado.png), [E28](evidencias/05-linux/E28-registro-sudo.png) |
| ATT&CK T1068 (explotación para elevar privilegios) | Riesgo residual; reducción de superficie, no prueba de explotación | [E57](evidencias/03-auditorias/E57-spooler-deshabilitado.png), [E59](evidencias/03-auditorias/E59-modulos-cis-cat.png) |

Mapeo conceptual de mitigaciones y evidencias; no certifica conformidad ni ejecución de técnicas ATT&CK. Se propone una política del caso que obligue a asignar permisos por función, separar cuentas administrativas, registrar accesos y revisar privilegios semanalmente; cualquier ampliación debe ser aprobada, justificada y revisada. Ver [política y matriz de controles](documentacion/Politica-y-controles.md).

**Riesgos residuales:** CIS-CAT 59%; diferencias SCT; LAPS no implementado; un único DC; actualizaciones pendientes observadas en E31; HTTP sin TLS; segmentación de tres niveles no implementada. El diagrama Tiering es un diseño lógico, no un control de aislamiento probado. La validación cruzada con otro grupo y el video siguen pendientes. Se verificaron los snapshots de DC01 (línea base y hardening final) y SRV-LNX01 (hardening final; sin línea base previa). Ver [E67](evidencias/09-entregables/E67-snapshots-dc01.png) y [E68](evidencias/09-entregables/E68-snapshot-ubuntu.png).



---

## 12. Conclusiones, entrega y referencias

El laboratorio demuestra separación de roles, restricciones de acceso, autenticación SSH por clave, ejecución de servicios sin root y automatización de reportes. Las pruebas de acceso positivo y negativo, acompañadas de registros, constituyen la evidencia principal del reto.

El diagnóstico final muestra mejora en riesgo PingCastle y en los controles específicos de baseline y módulos. El cumplimiento global CIS-CAT no mejoró; la transparencia de esta limitación permite priorizar el trabajo futuro. La lección principal es que el hardening debe medirse mediante resultados específicos y verificarse tras cada modificación, sin confundir una política configurada con una política efectiva.

**Entregables:** matriz RBAC, diagrama Tiering, exportaciones GPO, archivos nativos Policy Analyzer, scripts PowerShell y Bash, archivos Compose y capturas. El inventario de archivos recopilados se acredita en [E62](evidencias/09-entregables/E62-gpo-final.png), [E64](evidencias/09-entregables/E64-archivos-windows.png), [E65](evidencias/09-entregables/E65-archivos-ubuntu.png), [E66](evidencias/09-entregables/E66-archivos-docker.png). Los 43 archivos técnicos originales están incorporados en [windows](windows/), [ubuntu](ubuntu/) y [auditorias](auditorias/). Consultar la [verificación técnica](documentacion/Verificacion-tecnica.md), el [inventario SHA-256](documentacion/Inventario-SHA256.txt) y la [guía de publicación](documentacion/Completar-repositorio.md).

### Referencias
- Documento docente: *Proyectos Finales — Seguridad de Sistemas Operativos*, Reto 1, requisitos generales y rúbrica (PDF de la asignatura).
- [Guía de Markdown del docente](https://github.com/408k0/cy83r23c/blob/main/markdown.md).
- [NIST SP 800-53 Rev. 5](https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final).
- [NIST SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html).
- [MITRE ATT&CK](https://attack.mitre.org/).
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks).
- [Microsoft Security Compliance Toolkit](https://www.microsoft.com/en-us/download/details.aspx?id=55319).
- [Docker Compose](https://docs.docker.com/compose/).

Las evidencias se conservan con su numeración original. Las marcas de tiempo corresponden a los equipos capturados; no se modificaron las imágenes.

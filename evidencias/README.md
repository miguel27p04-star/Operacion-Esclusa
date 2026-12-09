# Catálogo de evidencias oficiales

Se recibieron 65 imágenes iniciales, numeradas E01–E66 salvo E39, y dos capturas adicionales de snapshots (E67 y E68): 67 imágenes en total. Los originales se conservaron byte a byte; solo se renombraron las copias. E07 es idéntica a E06 y E09/E10 a E08. No se inventó ninguna evidencia faltante.

## 01 Red

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E01](../evidencias/01-red/E01-hostname-dc01.png) | Nombre DC01 en Windows Server. | `Evidencia 1.png` |
| [E02](../evidencias/01-red/E02-interfaces-ubuntu.png) | Interfaces NAT y host-only de Ubuntu. | `Evidencia 2.png` |
| [E03](../evidencias/01-red/E03-ip-windows.png) | Direcciones IP de DC01 y puerta de enlace NAT. | `EVidencia 3.png` |
| [E04](../evidencias/01-red/E04-ping-desde-host.png) | Conectividad del host hacia ambos servidores; sin pérdida. | `EVIdencia 4- de mi maquina ping hacia ubuntu y windows.png` |
| [E05](../evidencias/01-red/E05-ping-desde-ubuntu.png) | Conectividad de Ubuntu hacia DC01 y host. | `Evidencia 5- de ubuntu ping hacia windows server y mi pc.png` |
| [E06](../evidencias/01-red/E06-ping-desde-dc01.png) | Conectividad de DC01 hacia Ubuntu y host. | `evidencia 6- de window sserver ping a ubuntu y mii maquina.png` |
| [E07](../evidencias/01-red/E07-ping-dc01-repetido.png) | Duplicado exacto de E06; no acredita instalación de AD por sí solo. | `EVidencia 7 instalacion de active directory y dns.png` |

## 02 Rbac

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E08](../evidencias/02-rbac/E08-dominio-esclusa.png) | Hostname, identidad de dominio y sufijo ESCLUSA.TEST. | `Evidencia 8 dominio.png` |
| [E09](../evidencias/02-rbac/E09-dominio-repetido.png) | Duplicado exacto de E08. | `EVidencia 9 pruebas superadas.png` |
| [E10](../evidencias/02-rbac/E10-dominio-repetido.png) | Duplicado exacto de E08. | `Evidencia 10.png` |
| [E15](../evidencias/02-rbac/E15-grupos-usuarios.png) | Consulta de cuatro grupos y usuarios; salida agrupada de PowerShell. | `Evidencia 15 usuarios y grupos.png` |
| [E16](../evidencias/02-rbac/E16-acl-ntfs.png) | ACL NTFS: Contabilidad y Operaciones modificación; Tecnología lectura y ejecución. | `Evidencia 16- permisos a los usuarios.png` |
| [E17](../evidencias/02-rbac/E17-delegacion-admin-ti.png) | Selección de GG_AdminTI en asistente de delegación; no muestra permisos finales. | `EVidencia 17-.png` |
| [E63](../evidencias/02-rbac/E63-matriz-grupos-final.png) | Correspondencia inequívoca de cuatro usuarios y grupos RBAC. | `evidencia 63- matriz RBAC de grupos y usuarios windows.png` |

## 03 Auditorias

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E11](../evidencias/03-auditorias/E11-pingcastle-inicial.png) | PingCastle inicial: riesgo 55/100. | `Evidencia 11 primera auditoria.png` |
| [E12](../evidencias/03-auditorias/E12-modelo-riesgos-pingcastle.png) | Modelo de riesgos del diagnóstico inicial. | `EVidencia 12 riesgos.png` |
| [E13](../evidencias/03-auditorias/E13-cis-cat-limitacion-windows.png) | Benchmarks disponibles en CIS-CAT Lite; Windows Server 2022 no aparece en la lista visible. | `Evidencia 13 limitacion de cis cat en windosw server.png` |
| [E14](../evidencias/03-auditorias/E14-cis-cat-inicial.png) | Ubuntu: 140 aprobados, 95 fallidos, 12 manuales; 60%. | `Evidencia 14 auditoria cis cat.png` |
| [E22](../evidencias/03-auditorias/E22-policy-analyzer-inicial.png) | Comparación inicial con diferencias de baseline y UAC. | `EVidencia 22- comparacion de policy.png` |
| [E55](../evidencias/03-auditorias/E55-policy-analyzer-antes.png) | Comparación de 166 elementos antes de remediaciones seleccionadas. | `evidencia 55- remedacion.png` |
| [E56](../evidencias/03-auditorias/E56-policy-analyzer-despues.png) | Comparación posterior: seis controles seleccionados coinciden; quedan diferencias. | `evidencia 56- despues de la remedaion.png` |
| [E57](../evidencias/03-auditorias/E57-spooler-deshabilitado.png) | Spooler pasa de Running/Automatic a Stopped/Disabled. | `evidencia 57- una remedacion de pingcastle.png` |
| [E58](../evidencias/03-auditorias/E58-pingcastle-final.png) | Riesgo final 50/100; anomalías 50, objetos obsoletos 30, privilegios 40, confianza 0. | `evideancia 58- auditoria final de pingcastle.png` |
| [E59](../evidencias/03-auditorias/E59-modulos-cis-cat.png) | Simulación modprobe: cinco módulos restringidos; Docker activo. | `evidencia 59 - remedacion de cis cat lite.png` |
| [E60](../evidencias/03-auditorias/E60-modulos-cis-cat-aprobados.png) | Cinco controles de módulos pasan a Pass. | `evidencia 60- remedaciones en pass.png` |
| [E61](../evidencias/03-auditorias/E61-cis-cat-final.png) | 138 aprobados, 97 fallidos, 12 manuales; 59%. | `evidencia 61- auditoria final de cis cat.png` |

## 04 Gpo

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E18](../evidencias/04-gpo/E18-politica-contrasenas.png) | Longitud 14, historial 24, complejidad, sin caducidad periódica. | `Evidencia 18- politicas.png` |
| [E19](../evidencias/04-gpo/E19-bloqueo-cuentas.png) | Umbral 10 y ventana/duración 15 minutos. | `evidencia 19- mas politicas.png` |
| [E20](../evidencias/04-gpo/E20-uac.png) | Configuraciones UAC, rechazo de elevación estándar y escritorio seguro. | `Evidencia 20.png` |
| [E21](../evidencias/04-gpo/E21-derechos-usuario.png) | Derechos administrativos seleccionados en GPO. | `evidencia 21- politicas de admiiiin.png` |
| [E23](../evidencias/04-gpo/E23-politica-dominio-efectiva.png) | Consulta de política efectiva de contraseña y bloqueo. | `evidencia 23- validando las politicas.png` |
| [E24](../evidencias/04-gpo/E24-gpresult.png) | GPO aplicadas en DC01. | `Evidencia 24-.png` |
| [E25](../evidencias/04-gpo/E25-respaldo-gpo-inicial.png) | Primera exportación de GPO y derechos. | `Evidencia 25.png` |
| [E26](../evidencias/04-gpo/E26-derechos-efectivos.png) | Tres derechos asignados al SID de Administradores. | `evidencia 26- validacion de derechos de usuarios.png` |

## 05 Linux

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E27](../evidencias/05-linux/E27-sudo-permitido-denegado.png) | Operador consulta cron y recibe rechazo al solicitar id como root. | `Evidencia- 27 sudo permitido y denegado.png` |
| [E28](../evidencias/05-linux/E28-registro-sudo.png) | Log de sudo; actividad autorizada y command not allowed. | `evidencia 28- auditoria sudo.png` |
| [E29](../evidencias/05-linux/E29-ssh-configuracion.png) | Configuración efectiva de SSH: clave obligatoria y root prohibido. | `Evidencia 29- ssh seguro mediante llave.png` |
| [E30](../evidencias/05-linux/E30-ssh-contrasena-denegada.png) | Intento de acceso exclusivamente por contraseña rechazado. | `Evidencia 30- acceso denegado mediante contraseña.png` |
| [E31](../evidencias/05-linux/E31-ssh-clave-permitida.png) | Conexión SSH por clave y verificación de identidad. | `evidencia 31- acceso permitido mediante clave.png` |
| [E32](../evidencias/05-linux/E32-registro-ssh.png) | Journal: sesiones históricas por contraseña y sesiones posteriores por clave. | `evidencia 32- registro auditoria.png` |

## 06 Docker

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E33](../evidencias/06-docker/E33-aplicacion-reservas.png) | Aplicación web disponible con registros de ejemplo. | `Evidencia 33- aplicacion funcionando de reserva.png` |
| [E34](../evidencias/06-docker/E34-contenedor-no-root.png) | UID 10001; no privilegiado, solo lectura, capacidades eliminadas. | `Evidencia 34- usuario no root.png` |
| [E35](../evidencias/06-docker/E35-recreacion-contenedor.png) | Recreación con Docker Compose y servicio activo. | `evidencia 35- recreacion del contendedor.png` |
| [E36](../evidencias/06-docker/E36-persistencia.png) | Registros conservados después de recrear el contenedor. | `Evidencia 36- persiste la base de datos.png` |

## 07 Automatizacion

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E37](../evidencias/07-automatizacion/E37-reporte-privilegios-windows.png) | Reporte inicial de grupos privilegiados de Windows. | `evidencia 37- grupos privilegiado.png` |
| [E38](../evidencias/07-automatizacion/E38-cuentas-inactivas-windows.png) | Grupos operadores vacíos, GG_AdminTI y ausencia de cuentas inactivas de 90 días. | `evidencia 38- cuentas inactivas.png` |
| [E40](../evidencias/07-automatizacion/E40-auditoria-linux.png) | Reporte Bash: grupos, sudoers válido y permisos efectivos. | `evidencia 40- auditoria.png` |
| [E41](../evidencias/07-automatizacion/E41-auditoria-linux-resultados.png) | Lastlog, registros sudo y configuración SSH. | `evidencia 41- auditoria resultados.png` |
| [E42](../evidencias/07-automatizacion/E42-reportes-linux-generados.png) | Fin del reporte manual y archivos restringidos. | `evidencia 42- reporte generado.png` |
| [E43](../evidencias/07-automatizacion/E43-cron-semanal.png) | Cron activo y programación semanal. | `evidencia 43- auditoriA automatica.png` |
| [E44](../evidencias/07-automatizacion/E44-cron-prueba.png) | Ejecución automática de prueba y nuevo reporte. | `evidencia 44- auditoria automatica.png` |
| [E45](../evidencias/07-automatizacion/E45-cron-verificacion-final.png) | Registro cron, horario semanal restaurado y reporte completo. | `Evidencia 45- fin de la auditoria.png` |
| [E46](../evidencias/07-automatizacion/E46-acl-scripts-windows.png) | ACL restringidas de scripts y reportes Windows. | `evidencia 46- proteccion de scripts a usuarios.png` |
| [E47](../evidencias/07-automatizacion/E47-reporte-automatico-windows.png) | Reporte automático Windows generado el 8 de diciembre. | `evidencia 47- reporte automatico.png` |
| [E48](../evidencias/07-automatizacion/E48-reporte-automatico-windows-fin.png) | Fin del reporte automático; grupos e inactividad. | `evidencia 48- reporte automatico 2.png` |

## 08 Validacion

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E49](../evidencias/08-validacion/E49-recursos-compartidos.png) | Permisos SMB por rol. | `Evidencia 49- recursos compartidos.png` |
| [E50](../evidencias/08-validacion/E50-acceso-permitido.png) | Auxiliar contable crea archivo en su recurso autorizado. | `evidencia 50 acceso permitido.png` |
| [E51](../evidencias/08-validacion/E51-acceso-denegado.png) | Acceso rechazado a Operaciones, Tecnología y C$. | `Evidencia 51- accesso denegado.png` |
| [E52](../evidencias/08-validacion/E52-evento-denegado.png) | Evento Security 5140/5145 asociado al auxiliar y recurso administrativo. | `evidencia 52 accesso denegado windows.png` |
| [E53](../evidencias/08-validacion/E53-resumen-eventos.png) | Nueve eventos: cinco éxitos y cuatro errores. | `evidencia 53 - eventos de audotoria resumen.png` |
| [E54](../evidencias/08-validacion/E54-grupos-efectivos-auxiliar.png) | Grupos de autorización del auxiliar, sin grupos administrativos visibles. | `evidencia 54 validacion de privilegios de usuario.png` |

## 09 Entregables

| N.º | Evidencia | Archivo original |
|---|---|---|
| [E62](../evidencias/09-entregables/E62-gpo-final.png) | Tres respaldos GPO, HTML, XML, derechos y auditoría. | `evidencia 62 exportacion definitiva windows GPO.png` |
| [E64](../evidencias/09-entregables/E64-archivos-windows.png) | Inventario final de GPO, script, tarea y reportes Windows. | `evidencia 64- scripts final de reportes..png` |
| [E65](../evidencias/09-entregables/E65-archivos-ubuntu.png) | Inventario de scripts, cron, configuraciones y reportes Ubuntu. | `evidencia 65- scrip final de reporte  de ubuntu.png` |
| [E66](../evidencias/09-entregables/E66-archivos-docker.png) | app.py, compose.yaml, Dockerfile y contenedor activo. | `evidencia 66- entrega final de docker.png` |
| [E67](09-entregables/E67-snapshots-dc01.png) | DC01: línea base insegura y hardening final. | Captura posterior de VMware |
| [E68](09-entregables/E68-snapshot-ubuntu.png) | SRV-LNX01: hardening final; no existe snapshot inicial. | Captura posterior de VMware |

# Matriz de roles y permisos (RBAC)

## Windows Server — esclusa.test

| Cuenta | Grupo | Contabilidad | Operaciones | Tecnología | Administración |
|---|---|---|---|---|---|
| auxiliar.contable | GG_Contabilidad | Modify / Change | Denegado probado | Denegado probado | C$ denegado probado |
| operador | GG_Operaciones | No asignado | Modify / Change | No asignado | No asignado por rol |
| ricardo | GG_TI | No asignado | No asignado | RX / Read | Cuenta cotidiana |
| ricardo.admin | GG_AdminTI | Sin permiso directo de grupo | Sin permiso directo de grupo | Sin permiso directo de grupo | Destinado a delegación; alcance no verificado |
| Administrador | Grupos integrados | Full | Full | Full | Administración de identidad |

Modify y RX corresponden a NTFS; Change y Read corresponden a SMB. «No asignado» significa ausencia de permiso directo según la ACL observada, no una prueba individual de acceso. Administradores y SYSTEM tienen control total NTFS. Evidencias: [E16](../evidencias/02-rbac/E16-acl-ntfs.png), [E17](../evidencias/02-rbac/E17-delegacion-admin-ti.png), [E37](../evidencias/07-automatizacion/E37-reporte-privilegios-windows.png), [E38](../evidencias/07-automatizacion/E38-cuentas-inactivas-windows.png), [E49](../evidencias/08-validacion/E49-recursos-compartidos.png), [E50](../evidencias/08-validacion/E50-acceso-permitido.png), [E51](../evidencias/08-validacion/E51-acceso-denegado.png), [E54](../evidencias/08-validacion/E54-grupos-efectivos-auxiliar.png), [E63](../evidencias/02-rbac/E63-matriz-grupos-final.png).

## Ubuntu y Docker

| Identidad | Grupo o contexto | Acceso permitido | Límite |
|---|---|---|---|
| usradmin-lnx | esclusa_admin, sudo | Administración sudo | Acceso SSH por clave |
| operador-lnx | esclusa_operadores | Consulta del estado de cron | No puede ejecutar id como root |
| appuser | Contenedor, UID/GID 10001 | Aplicación y directorio de datos | No root, sin capacidades, sin nuevos privilegios |

Evidencias: [E27](../evidencias/05-linux/E27-sudo-permitido-denegado.png), [E28](../evidencias/05-linux/E28-registro-sudo.png), [E29](../evidencias/05-linux/E29-ssh-configuracion.png), [E34](../evidencias/06-docker/E34-contenedor-no-root.png), [E40](../evidencias/07-automatizacion/E40-auditoria-linux.png).

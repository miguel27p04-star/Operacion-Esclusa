# Informe de validación cruzada — Operación Esclusa

**Estado: plan preparado; ejecución y resultados pendientes.**  
Reto 1 · Sección D-CS-3-2 · Profesor: Juan Pablo Zelayandia  
Miguel Gonzalez (Windows) · Fabio Rodriguez (arquitectura) · Aljasser Blackman (Linux y automatización)

## 1. Objetivo y alcance

Comprobar de manera independiente que los controles de otro grupo funcionan y permitir que ese grupo revise nuestro laboratorio. El enunciado docente (cronograma, evaluación y reglas éticas) exige validación entre grupos, un plan acordado con al menos tres técnicas ATT&CK, remediación y verificación de hallazgos. Esta actividad vale 10 % de la calificación. Los controles internos de Operación Esclusa ya ensayados no sustituyen la revisión externa.

## 2. Acuerdo de revisión

- Grupo contraparte y representantes: ____________________
- Fecha y hora reales: ____________________
- Laboratorios y activos autorizados: ____________________
- Alcance y plan aprobado por ambos equipos y el profesor: ____________________
- Firmas o confirmación de los dos equipos: ____________________

Solo se revisan laboratorios virtuales autorizados; no se intervienen redes institucionales ni equipos ajenos al acuerdo. No compartir contraseñas ni claves privadas. Las comprobaciones propuestas son defensivas y no ejecutan técnicas de ataque. Las actividades ATT&CK exigidas por el docente quedan sujetas a su plan supervisado.

## 3. Práctica previa y controles que conviene revisar

| Revisor propuesto | Control y referencia conceptual ATT&CK | Comprobación defensiva | Resultado esperado en nuestro laboratorio |
|---|---|---|---|
| Fabio | Cuentas válidas (T1078) | Revisar matriz RBAC, grupos y evidencias de acceso con el responsable de Windows. | Cuenta contable sin grupos administrativos; acceso limitado por rol. |
| Miguel | Abuso de mecanismos de elevación (T1548) | Revisar las reglas sudo, la configuración UAC y los registros de autorización con los responsables. | Privilegios limitados al rol; registro de solicitudes rechazadas. |
| Aljasser | Servicios remotos: SSH (T1021.004) | Revisar configuración de autenticación SSH, registros y alcance de red junto al responsable. | Root y contraseña deshabilitados; autenticación por clave; acceso restringido al laboratorio. |

Estos tres puntos son referencias de controles para discusión y comprobación defensiva, no resultados de tres técnicas ejecutadas. Adaptar al laboratorio de la contraparte con su autorización. El docente debe definir y supervisar las pruebas ATT&CK correspondientes. Cada grupo registra por separado lo que revisa y lo que recibe.

## 4. Registro de ejecución real

| ID | Grupo evaluado / revisor | Control o técnica acordada | Resultado observado y evidencia | Hallazgo, remediación y nueva verificación |
|---|---|---|---|---|
| VC-01 | Por completar | Por completar | Pendiente | Pendiente |
| VC-02 | Por completar | Por completar | Pendiente | Pendiente |
| VC-03 | Por completar | Por completar | Pendiente | Pendiente |
| VC-04 (recepción de revisión) | Por completar | Por completar | Pendiente | Pendiente |

Agregar filas para registrar las tres pruebas de cada dirección cuando corresponda. Adjuntar capturas autorizadas y registrar fechas, archivos y resultados. Usar estados: Conforme / No conforme / No probado; nunca marcar conforme sin evidencia. Si se identifica un hallazgo, el propietario del laboratorio registra su corrección y repite la comprobación; si no se remedia, dejarlo como pendiente. Registrar también el informe de auditoría final posterior a esta actividad si se realiza.

## 5. Conclusión y práctica para la exposición

**Situación actual:** contamos con pruebas internas y auditorías, pero todavía no existe una validación externa ejecutada ni firmada. Los resultados quedan pendientes de la reunión con el otro grupo.

Para explicar oralmente: «La validación cruzada busca comprobar de forma independiente que las medidas de seguridad realmente funcionan. Nuestro equipo revisa un laboratorio de otro grupo y recibe su revisión, dentro de un alcance autorizado. Registramos los resultados, corregimos los hallazgos y comprobamos las correcciones. Las pruebas internas que ya realizamos sirven como preparación, no como sustituto de esa revisión».

**Fuente:** PDF del docente, *Proyectos Finales — Seguridad de Sistemas Operativos*, páginas 4, 22–24 (cronograma, entregables, ponderación, rúbrica y reglas éticas).

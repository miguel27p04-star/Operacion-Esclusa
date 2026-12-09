# Política propuesta de identidad y mínimo privilegio

**Alcance:** usuarios, administradores y servicios de Logística Istmeña S.A. en el escenario de laboratorio.

- Las cuentas se asignan a personas o servicios identificables y reciben únicamente permisos necesarios para su rol. Las altas, bajas y modificaciones deben ser autorizadas por el responsable correspondiente.
- Las cuentas de administración se separan de las de uso cotidiano. La delegación debe documentarse y revisarse; no se concederá administración de dominio por comodidad.
- El acceso SSH se limita a claves autorizadas, sin acceso remoto directo de root. Las claves privadas se protegen y no se publican.
- Los servicios se ejecutan con usuarios dedicados sin root siempre que sea viable; los datos persistentes deben tener permisos mínimos.
- Las actividades administrativas y los accesos a recursos se registran. Se revisan semanalmente privilegios y cuentas sin actividad registrada, verificando los hallazgos antes de deshabilitar una cuenta.
- La política de autenticación se revisará frente a NIST SP 800-63B-4; los valores de laboratorio no equivalen a conformidad integral. Las excepciones se justifican, autorizan y someten a revisión.
- Las evidencias, reportes y configuraciones se conservan con acceso limitado. Los resultados se comparten únicamente con personas autorizadas.

**Indicadores propuestos:** número de cuentas privilegiadas por grupo, cuentas candidatas a revisión de inactividad, ejecuciones de auditoría completadas, accesos no autorizados registrados y evolución de controles de baseline. El mapeo de NIST, CIS y ATT&CK se encuentra en la sección 11 del [informe](../README.md).

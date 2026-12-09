# Resumen ejecutivo

**Para:** Itzel Moreno, Gerencia General de Logística Istmeña S.A.  
**Asunto:** Reducción del riesgo asociado a privilegios excesivos

La solución propuesta separa las cuentas administrativas de las de trabajo cotidiano y concede acceso según las responsabilidades de cada puesto. En Windows se verificó que un auxiliar contable puede trabajar en su carpeta, pero no acceder a recursos de otras áreas ni al recurso administrativo del servidor. En Ubuntu, el operador puede consultar un servicio autorizado, pero no ejecutar otras operaciones como root. Ambos tipos de rechazo quedan registrados.

El servicio de reservas se ejecuta sin privilegios root y conserva los registros después de recrear el contenedor. Las revisiones de privilegios se automatizaron en Windows y Linux para facilitar el seguimiento periódico.

Los resultados son parciales, pero verificables: PingCastle pasó de 55 a 50 puntos de riesgo, seis configuraciones de auditoría seleccionadas coincidieron con la baseline Windows y cinco controles CIS de módulos se corrigieron. El cumplimiento global de Ubuntu pasó de 60% a 59%, por lo que no se puede presentar como una mejora general. Persisten configuraciones pendientes y limitaciones de arquitectura propias del laboratorio.

**Decisión recomendada:** mantener la separación de cuentas, conservar los registros y reportes periódicos, y planificar una segunda etapa para evaluar las diferencias restantes, las actualizaciones, la protección de credenciales administrativas y la separación real de segmentos. El prototipo de reservas no debe exponerse como servicio de producción sin controles adicionales.

La conclusión del ejercicio es que el mínimo privilegio limita el impacto de las operaciones ensayadas; no constituye una garantía absoluta contra cualquier compromiso. La evidencia está disponible en el [informe técnico](../README.md) y el [catálogo](../evidencias/README.md).

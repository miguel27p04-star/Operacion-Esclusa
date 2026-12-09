# Completar y publicar el repositorio

Paquete consolidado: contiene el informe Markdown, documentos de apoyo, 67 capturas y 43 archivos técnicos originales. Las carpetas `windows`, `ubuntu` y `auditorias` ya están incorporadas. Consultar el [anexo de verificación](Verificacion-tecnica.md). Se recibió únicamente el HTML/XML final de PingCastle; agregar las parejas anteriores solo si se conservan. Mantener los comprimidos originales como respaldo local. No incluir contraseñas, claves privadas o bases de datos personales. Mantener el repositorio privado y compartir acceso con el profesor autorizado.

## Publicación desde navegador

1. Extraer este ZIP. Abrir la carpeta `Operacion-Esclusa` y comprobar que README.md está al mismo nivel que `evidencias` y `documentacion`.
2. Comprobar las carpetas técnicas ya incorporadas; los archivos Word (informe técnico de 12 páginas y resumen de 1 página) ya están en `documentacion`.
3. Crear un repositorio privado del grupo en GitHub (sin README automático si aún está vacío).
4. En el repositorio, usar Add file → Upload files y arrastrar los archivos y carpetas de la raíz extraída. Hacerlo por lotes si la interfaz no acepta todos los archivos a la vez. No subir únicamente el ZIP: así no se verá el informe Markdown.
5. Confirmar el commit, abrir README.md y verificar que las imágenes y los enlaces internos se visualicen. Compartir acceso al profesor y registrar aportes reales de los integrantes.

## Lista de comprobación según el documento docente

- [x] Informe técnico en Markdown y Word (12 páginas), resumen ejecutivo en Markdown y Word (1 página) y documentación RBAC/tiering.
- [x] Evidencias de diagnóstico, implementación, pruebas de autorización y auditoría final.
- [x] Incorporar los originales técnicos recibidos en el paquete local (pendiente subirlos a GitHub).
- [x] Identificación de los tres integrantes, docente y sección.
- [x] Roles principales confirmados.
- [ ] Coevaluación con resultados reales.
- [x] Snapshots finales de DC01 y SRV-LNX01, y línea base de DC01 (E67/E68).
- [ ] Limitación: no existe snapshot inicial de Ubuntu; no se puede recuperar retroactivamente.
- [x] Plan y formato de informe de validación cruzada preparados.
- [ ] Ejecutar con otro grupo autorizado y completar resultados y firmas reales: [formato](Validacion-cruzada.md).
- [ ] Preparar video de 8–10 minutos, defensa de 15 minutos y demostración en vivo.
- [x] Incorporar los nombres reales de los integrantes en el informe y el README.
- [ ] Confirmar con el docente la modalidad final de entrega.

La guía Markdown del docente describe la sintaxis, no una plantilla obligatoria específica. Se utilizó el PDF del reto para estructurar el informe.

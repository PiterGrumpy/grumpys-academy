# Python: Avanzado — Itinerario

**Curso:** `python-avanzado`.\
**Lecciones:** 65 (U16–U23 y U25) más la unidad de proyecto final U24.\
**Prerrequisito:** Python: Intermedio o conocimientos equivalentes.\
**Perfil de salida:** construir, asegurar, documentar, probar y desplegar una aplicación pequeña con base de datos y API, y presentar un proyecto junior defendible.

Los códigos `U` y `L` son internos de este documento. Los nombres públicos de las unidades son los que van entre paréntesis en cada encabezado.

## U16 — Bases de datos y SQL (8 lecciones)

1. **L16.1 — Modelado relacional:** tablas, filas, columnas, claves primarias y foráneas.
2. **L16.2 — SQL esencial:** `SELECT`, `INSERT`, `UPDATE`, `DELETE`, `WHERE`, `ORDER BY` y `LIMIT`.
3. **L16.3 — Relaciones:** uno a uno, uno a muchos y muchos a muchos; `JOIN`, integridad referencial y normalización introductoria.
4. **L16.4 — Agregaciones:** `COUNT`, `SUM`, `AVG`, `GROUP BY` y `HAVING`.
5. **L16.5 — SQLite desde Python:** conexión, cursor, parámetros y transacciones; evitar concatenar entradas y usar consultas parametrizadas.
6. **L16.6 — Esquema y migraciones:** crear tablas, restricciones y evolución controlada del esquema.
7. **L16.7 — ORM como herramienta:** qué problema resuelve, modelos, sesiones y consultas; comparar SQL directo con ORM sin ocultar SQL.
8. **L16.8 — Pruebas y rendimiento básico:** base temporal, índices introductorios y consultas verificables.

**Práctica y cierre:** migrar el almacenamiento del gestor de JSON a SQLite; diseñar tablas sencillas, escribir joins y ejecutar consultas seguras desde Python (etapa 7 del proyecto).

## U17 — APIs con Python (9 lecciones)

1. **L17.1 — Arquitectura mínima de una API:** rutas, handlers, servicios, repositorios y modelos; separar HTTP de las reglas de negocio.
2. **L17.2 — Framework:** introducción práctica a FastAPI (o alternativa acordada); instalación, aplicación, servidor de desarrollo y documentación automática.
3. **L17.3 — Endpoints y métodos:** rutas, parámetros de ruta, query y body.
4. **L17.4 — Validación y esquemas:** modelos de entrada y salida, tipos, campos requeridos y errores de validación.
5. **L17.5 — Códigos de estado y errores:** respuestas correctas, recursos inexistentes, conflictos y errores internos.
6. **L17.6 — Persistencia:** conectar la API con la capa de servicio y la base de datos.
7. **L17.7 — Configuración y seguridad básica:** CORS cuando proceda, secretos, validación, límites de confianza y no filtrar trazas.
8. **L17.8 — Pruebas de API:** cliente de pruebas, fixtures y base aislada.
9. **L17.9 — Documentación de API:** OpenAPI, ejemplos de petición y respuesta, contrato estable.

**Práctica y cierre:** exponer las operaciones CRUD de tareas mediante una API con validación, persistencia, pruebas y documentación de endpoints (etapa 8 del proyecto).

## U18 — Concurrencia y asincronía (7 lecciones)

1. **L18.1 — Proceso, hilo y tarea:** diferencias conceptuales y casos de uso.
2. **L18.2 — I/O-bound frente a CPU-bound:** cuándo la concurrencia puede ayudar y cuándo no.
3. **L18.3 — `async` y `await`:** coroutines, event loop y operaciones cooperativas.
4. **L18.4 — Async I/O:** llamadas HTTP o acceso asíncrono con bibliotecas compatibles.
5. **L18.5 — Errores y cancelación:** excepciones, timeout y cancelación a nivel introductorio.
6. **L18.6 — Threading y multiprocessing:** panorama, límites del GIL según versión e implementación, elección prudente.
7. **L18.7 — Criterios de uso:** no introducir asincronía en una aplicación simple sin necesidad medible.

**Práctica y cierre:** comparar llamadas HTTP secuenciales y concurrentes con límites y timeouts; explicar cuándo usar ejecución secuencial, async o procesos sin prometer mejoras automáticas.

## U19 — Seguridad y robustez (8 lecciones)

1. **L19.1 — Principios básicos:** mínimo privilegio, validación, límites de confianza y manejo de secretos.
2. **L19.2 — Inyección:** SQL injection y consultas parametrizadas; comandos del sistema y cautelas.
3. **L19.3 — Datos sensibles:** no registrar contraseñas ni tokens; configuración fuera del código y rotación conceptual.
4. **L19.4 — Contraseñas:** hash con algoritmos especializados mediante bibliotecas mantenidas; nunca cifrado reversible ni hash rápido genérico.
5. **L19.5 — Errores y exposición:** no mostrar stack traces ni detalles internos a clientes.
6. **L19.6 — Dependencias:** actualizaciones, vulnerabilidades conocidas y revisión de paquetes.
7. **L19.7 — Validación y límites:** tamaño de entrada, tipos, permisos y archivos.
8. **L19.8 — Checklist de seguridad:** revisar configuración, secretos, SQL, logs, errores y dependencias.

**Práctica y cierre:** revisar la seguridad básica del gestor y la API y corregir hallazgos didácticos; identificar riesgos comunes y proponer mitigaciones proporcionadas.

## U20 — Logging y configuración (5 lecciones)

1. **L20.1 — Logging estructurado:** niveles, contexto y mensajes accionables.
2. **L20.2 — Configuración por entorno:** desarrollo, pruebas y ejecución; variables de entorno y valores por defecto seguros.
3. **L20.3 — Health checks:** disponibilidad básica y comprobación de dependencias.
4. **L20.4 — Métricas y trazas:** qué preguntas responden y cuándo son necesarias.
5. **L20.5 — Diagnóstico:** correlacionar petición, logs, errores y pruebas sin registrar información sensible.

**Práctica y cierre:** incorporar configuración y logging coherentes a la API; diagnosticar un fallo simulado a partir de logs útiles.

## U21 — Despliegue y entrega (7 lecciones)

1. **L21.1 — Desarrollo frente a producción:** configuración, dependencias, secretos y diferencias operativas.
2. **L21.2 — Servidor y proceso:** comando de arranque, puerto, señales y logs.
3. **L21.3 — Contenedores: fundamentos:** imagen, contenedor, Dockerfile y variables de entorno; construir una imagen sencilla si el entorno lo permite.
4. **L21.4 — Despliegue:** plataforma sencilla o servidor de prácticas; variables, persistencia y límites del plan gratuito.
5. **L21.5 — Migraciones y datos:** esquema, persistencia y copias de seguridad a nivel introductorio.
6. **L21.6 — CI básica:** pipeline que instala dependencias y ejecuta lint y tests en cada cambio.
7. **L21.7 — Verificación posterior:** comprobar endpoint, logs, configuración y rollback sencillo.

**Práctica y cierre:** desplegar una versión de la API en un entorno accesible o reproducir el proceso localmente con contenedor; documentar y repetir la entrega sin pasos ocultos.

## U22 — Arquitectura y diseño (7 lecciones)

1. **L22.1 — Separación de responsabilidades:** presentación, dominio, servicios y persistencia.
2. **L22.2 — Acoplamiento y cohesión:** dependencias explícitas y límites entre módulos.
3. **L22.3 — SOLID: introducción pragmática:** cada principio con ejemplos pequeños y advertencia contra su aplicación mecánica.
4. **L22.4 — Patrones habituales:** Repository, Factory y Strategy como herramientas, no recetas.
5. **L22.5 — Configuración y dependencias:** inyección sencilla y evitar singletons o globales innecesarios.
6. **L22.6 — Refactorización guiada:** detectar duplicación, funciones extensas, dependencias circulares y abstracciones prematuras.
7. **L22.7 — Decisiones técnicas:** documentar alternativas, trade-offs y motivos de una elección.

**Práctica y cierre:** revisar la arquitectura del proyecto y justificar una refactorización pequeña; explicar el flujo de una petición desde la ruta hasta la persistencia.

## U23 — Código ajeno y equipo (7 lecciones)

1. **L23.1 — Orientarse en un repositorio:** README, árbol de archivos, configuración, dependencias y tests.
2. **L23.2 — Seguir un flujo:** buscar símbolos, referencias, llamadas y puntos de entrada.
3. **L23.3 — Investigar un bug:** reproducir, reducir, formular hipótesis y escribir un test de regresión.
4. **L23.4 — Issues y tareas:** aclarar requisitos, criterios de aceptación y alcance.
5. **L23.5 — Revisiones de código:** feedback concreto, preguntas, riesgos y tono profesional.
6. **L23.6 — Comunicación técnica:** describir cambios, bloqueos, incertidumbre y decisiones.
7. **L23.7 — Uso responsable de IA:** verificar código generado, tests, licencias, seguridad y comprensión; no aceptar código que no se pueda explicar.

**Práctica y cierre:** trabajar sobre un repositorio didáctico preparado por el agente: localizar un bug, proponer un cambio y redactar una pull request. Requiere preparar ese repositorio didáctico.

## U24 — Proyecto final (unidad de proyecto)

**Enunciado:** completar el gestor de tareas como aplicación Python con API, persistencia y entrega reproducible.

**Requisitos funcionales:** crear, consultar, actualizar y eliminar tareas; cada tarea con identificador, título, descripción opcional, estado y fechas relevantes; filtrar por estado y buscar por texto; validar entradas y responder con errores adecuados; persistir en SQLite; exponer API HTTP documentada; ofrecer ejemplos de uso.

**Requisitos técnicos:** módulos con responsabilidades claras; entorno y dependencias reproducibles; type hints en interfaces relevantes; formato y linting configurados; tests unitarios y de integración en rutas críticas; SQL parametrizado o ORM bien configurado; logging sin secretos; configuración por entorno; README completo; Git con historial comprensible; procedimiento de ejecución y despliegue documentado.

**Entregables:** repositorio; README y guía de instalación; código fuente; tests y evidencia de ejecución; esquema de datos o migraciones; documentación de API y ejemplos; documento breve de decisiones técnicas y limitaciones; demostración o recorrido explicado.

**Rúbrica orientativa (100 puntos):** funcionalidad y cumplimiento 20; diseño, modularidad y legibilidad 15; persistencia y datos 10; tests y calidad automatizada 15; API, validación y errores 10; seguridad y configuración 10; Git, documentación y reproducibilidad 10; capacidad de explicar decisiones y depurar 10. Umbral orientativo: 70/100 y ningún fallo crítico de seguridad, pérdida de datos o imposibilidad de ejecutar. Es feedback, no una certificación laboral.

## U25 — Evaluación y plan de mejora (7 lecciones)

1. **L25.1 — Prueba práctica de Python:** resolver una tarea con colecciones, funciones, errores y tests.
2. **L25.2 — Lectura y depuración:** explicar un módulo desconocido y corregir un bug.
3. **L25.3 — SQL y API:** consultas, modelado básico y explicación de endpoints.
4. **L25.4 — Git y colaboración:** describir un flujo de trabajo y resolver un conflicto conceptual.
5. **L25.5 — Entrevista técnica junior:** explicar decisiones, complejidad básica, pruebas y trade-offs.
6. **L25.6 — Portfolio:** presentar el proyecto, README, capturas o demo y contribuciones.
7. **L25.7 — Plan individual:** priorizar brechas, proponer ejercicios y definir la siguiente especialización.

**Evidencia:** informe de competencias con nivel demostrado, ejemplos, lagunas y plan de 2–4 semanas.

## Proyecto longitudinal

Continúa el proyecto de Intermedio:

7. Persistencia SQL con SQLite (U16).
8. API HTTP para consultar y gestionar tareas (U17).
9. Configuración, logging, empaquetado y ejecución reproducible (U20–U21).
10. Entrega final documentada, probada y desplegable (U24).

## Hitos

- **H5 — Aplicación conectada (U16–U18):** base de datos, API propia y criterio de concurrencia.
- **H6 — Entrega junior (U19–U25 y U24):** proyecto final probado, documentado y ejecutable. Cierre de Avanzado.

Cada hito se evalúa con una tarea nueva, no solo con preguntas de memoria.

## Después del curso (opcional)

Rutas de especialización que no son necesarias para completar el nivel junior: automatización y scripting con CLI; backend ampliado (autenticación, PostgreSQL, caché, CI/CD); datos con NumPy, pandas y notebooks; aplicaciones de escritorio; y automatización de pruebas o QA. Solo se abren cuando el alumno elige una especialización.

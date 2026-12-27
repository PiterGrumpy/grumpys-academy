# Pendientes para finalizar el curso de Python

**Fecha:** 2026-12-27.\
**Fuentes:** `CONTENIDO_CURSO_PYTHON.md` (índice maestro v1.1), `SKILL_DESARROLLO_LECCIONES_PYTHON.md` (v1.5), `PROGRESO.md`, `src/content/lessons/` y ADR 0007, 0008, 0010, 0012, 0015, 0016, 0019 y 0020.

Este documento interno inventaría lo que falta para cerrar el curso «Python desde cero hasta nivel junior» según el itinerario planificado. No sustituye al índice maestro: el orden, los objetivos y los contenidos de cada lección se toman de `CONTENIDO_CURSO_PYTHON.md`, y el formato de autoría de la skill v1.5.

## 1. Resumen ejecutivo

- **Publicadas:** 30 de las 170 lecciones numeradas del índice (17,6 %), repartidas en 5 unidades completas: U0 «Antes de empezar» (5), U1 «Primeros Pasos» (6), U2 «Control de flujo» (6), U3 «Colecciones de datos» (6) y U4 «Funciones y diseño modular» (7). La última lección publicada es **«Paquetes y organización»** (`order: 30`), que cierra la unidad de funciones y anuncia como siguiente «Clases de errores».
- **Pendientes de contenido:** **140 lecciones numeradas** en 20 unidades (U5–U23 y U25) más el **proyecto final integrador de la unidad U24**, que no tiene lecciones numeradas. En total quedan 21 unidades por abrir.
- **Pendientes de evaluación:** las 30 lecciones publicadas están «pendiente de autoevaluación» y no hay evidencia recibida del alumno. El H1 (U0–U2) tiene el contenido completo, pero su evaluación sigue pendiente.
- **Estado documental:** al día desde el 2026-12-27. `PROGRESO.md`, `AGENT.md`, `MEMORY.md`, `README.md`, `docs/architecture.md`, `docs/pedagogical-methodology.md` y `docs/content-conventions.md` reflejan las 30 lecciones, el cierre de U4 y ADR 0001–0020.

### Reparto por partes

| Parte                         | Unidades | Lecciones numeradas | Publicadas | Pendientes |
| ----------------------------- | -------- | ------------------: | ---------: | ---------: |
| I. Fundamentos y autonomía    | U0–U7    |                  47 |         30 |         17 |
| II. Python intermedio         | U8–U14   |                  51 |          0 |         51 |
| III. Desarrollo de aplicación | U15–U21  |                  51 |          0 |         51 |
| IV. Preparación profesional   | U22–U25  |                  21 |          0 |         21 |
| **Total**                     | **26**   |             **170** |     **30** |    **140** |

Además de las 140 lecciones numeradas, falta publicar el material del proyecto final de U24.

## 2. Estado real de lo publicado

| Unidad | Nombre público (`unit`)    | Lecciones | Estado          |
| ------ | -------------------------- | --------: | --------------- |
| U0     | Antes de empezar           |         5 | Completa        |
| U1     | Primeros Pasos             |         6 | Completa        |
| U2     | Control de flujo           |         6 | Completa        |
| U3     | Colecciones de datos       |         6 | Completa        |
| U4     | Funciones y diseño modular |         7 | Completa        |
| U5–U25 | Pendientes de abrir        |       140 | Sin desarrollar |

Cada lección existente sigue el formato de ADR 0007, 0008, 0010, 0012, 0015 y 0016: soluciones ocultas con `<details>`, un único mini-proyecto final, títulos sin códigos, lectura directa y bloques con lenguaje declarado.

### Proyecto longitudinal acumulado

El gestor de tareas existe como aplicación de consola en memoria:

- Lista de diccionarios con `id` estable, etiquetas mediante conjuntos y consultas con comprensiones.
- Menú con centinela `fin`, alta, listado, búsqueda, edición, borrado y resumen.
- Primeras funciones auxiliares y separación en módulos y paquetes dentro de la carpeta de trabajo `python-curso`.
- Sin persistencia, sin tests, sin clases, sin base de datos y sin API.

## 3. Inventario de lecciones pendientes

Los nombres de unidad que aparecen entre paréntesis son una **propuesta abierta** para el campo `unit`; al abrir cada unidad habrá que fijar el nombre público definitivo siguiendo ADR 0015.

### Parte I — Fundamentos y autonomía con Python

Quedan 17 lecciones en 3 unidades.

#### U5. Errores, excepciones y depuración (5 lecciones; `unit` propuesto: «Errores y depuración»)

- **Clases de errores:** errores de sintaxis, ejecución y lógica; lectura del traceback desde la última línea hacia el origen.
- **Excepciones:** `try`, `except`, `else`, `finally`; excepciones comunes; capturar excepciones específicas y evitar `except` genérico silencioso.
- **Lanzar errores:** `raise`, validación de argumentos, mensajes útiles y excepciones propias de forma introductoria.
- **Depuración sistemática:** reproducir, aislar, formular hipótesis, inspeccionar y verificar; breakpoints y depurador del editor.
- **Robustez de entradas:** validación, normalización, límites y mensajes para usuarios; no confundir validación con ocultar errores.
- **Práctica:** endurecer el gestor de tareas frente a entradas vacías, IDs inexistentes y datos inválidos.
- **Criterio de salida:** diagnosticar un traceback sencillo y elegir qué excepción manejar.
- **Proyecto:** refuerzo de validación y manejo de errores antes de persistir.

#### U6. Archivos y formatos de datos (6 lecciones; `unit` propuesto: «Archivos y formatos de datos»)

- **Rutas y archivos:** `pathlib`, rutas portables, existencia y creación de directorios.
- **Lectura y escritura:** `open`, modos, codificación UTF-8, `with` y cierre seguro; texto, líneas, `append` y sobrescritura.
- **CSV:** `csv.reader`, `DictReader`, `writer`, cabeceras, delimitadores, datos faltantes y normalización.
- **JSON:** `json.load`, `loads`, `dump`, `dumps`; tipos compatibles, indentación, codificación y errores de formato.
- **Persistencia del proyecto:** cargar al iniciar y guardar al modificar; archivo inexistente, vacío, corrupto y versiones básicas del esquema.
- **Serialización y límites:** diferencia entre serializar y guardar objetos arbitrarios; no cargar datos no confiables con `pickle`.
- **Práctica:** añadir persistencia JSON al gestor y exportación CSV.
- **Criterio de salida:** leer y escribir datos estructurados sin perder información ante errores comunes.
- **Proyecto:** etapa 4 del proyecto longitudinal (persistencia en JSON y manejo de archivos).

#### U7. Calidad, estilo y documentación (6 lecciones; `unit` propuesto: «Calidad y documentación»)

- **PEP 8 y legibilidad:** nombres, espacios, líneas, imports y organización.
- **Docstrings y comentarios:** documentar propósito, parámetros, retorno, excepciones y decisiones no obvias; comentarios que explican el porqué.
- **Type hints:** anotaciones de variables, parámetros y retornos; `list[str]`, `dict`, uniones y tipos básicos; las anotaciones no validan en ejecución.
- **Herramientas de calidad:** formateador y linter (por ejemplo, Ruff), configuración y resolución de advertencias entendiendo su causa.
- **Refactorización:** mejorar estructura sin cambiar comportamiento; duplicación, complejidad, nombres y funciones demasiado grandes.
- **README:** objetivo, requisitos, instalación, ejecución, ejemplos y limitaciones.
- **Práctica:** aplicar formato, linting, anotaciones y README al gestor.
- **Criterio de salida:** preparar un repositorio que otra persona pueda ejecutar siguiendo instrucciones.
- **Proyecto:** documentación, calidad y legibilidad del gestor.

### Parte II — Python intermedio y prácticas de desarrollo

Quedan 51 lecciones en 7 unidades.

#### U8. Orientación a objetos aplicada (8 lecciones; `unit` propuesto: «Orientación a objetos»)

- **Objetos y clases:** estado, comportamiento, instancia, atributos y métodos.
- **Constructor e identidad:** `__init__`, `self`, atributos de instancia y de clase.
- **Encapsulación práctica:** convenciones públicas/privadas, propiedades y validación de estado.
- **Composición:** objetos que contienen o colaboran con otros objetos; preferir composición cuando represente mejor el dominio.
- **Herencia y polimorfismo:** sobrescritura, `super`, sustitución y riesgos de jerarquías rígidas.
- **Métodos especiales:** `__repr__`, `__str__`, igualdad y orden; implementar solo los necesarios.
- **Dataclasses y enumeraciones:** `dataclasses`, `field`, `Enum` y modelos de datos.
- **Diseño orientado a objetos:** responsabilidades, acoplamiento, cohesión y cuándo no crear una clase.
- **Práctica:** modelar `Task`, `TaskList` o servicios del gestor, comparando una solución funcional con otra orientada a objetos.
- **Criterio de salida:** justificar el uso de clases y diseñar una colaboración simple entre objetos.
- **Proyecto:** etapa 5 del proyecto longitudinal (diseño orientado a objetos cuando aporte valor).

#### U9. Iteradores, generadores y context managers (5 lecciones; `unit` propuesto: «Iteradores y generadores»)

- **Iterables e iteradores:** `iter`, `next`, protocolo de iteración y `StopIteration`.
- **Generadores:** `yield`, evaluación perezosa y consumo único.
- **Expresiones generadoras:** diferencias con comprensiones y ahorro de memoria.
- **Context managers:** `with`, protocolo `__enter__`/`__exit__` y `contextlib`.
- **Aplicaciones:** procesamiento por lotes, lectura de archivos grandes y gestión de recursos.
- **Práctica:** generador de tareas filtradas y context manager sencillo para medir o gestionar un recurso.
- **Criterio de salida:** explicar cuándo conviene una secuencia perezosa y usar `with` correctamente.

#### U10. Biblioteca estándar esencial (7 lecciones; `unit` propuesto: «Biblioteca estándar»)

- **Fechas y horas:** `datetime`, `date`, `timedelta`, formatos y zonas horarias a nivel introductorio.
- **Matemáticas y aleatoriedad:** `math`, `statistics`, `random`; azar reproducible frente a seguridad.
- **Expresiones regulares:** `re`, patrones básicos, grupos y límites; no usarlas si una operación de cadenas es más clara.
- **Colecciones especializadas:** `Counter`, `defaultdict`, `deque`, `namedtuple` cuando aporte valor.
- **Utilidades:** `itertools`, `functools`, `operator`, `collections` y `textwrap` en escenarios prácticos.
- **Procesos y entorno:** `os`, `sys`, `subprocess` con cautela; argumentos, variables de entorno y códigos de salida.
- **Logging:** niveles, handlers, formato y diferencia entre logging y `print`.
- **Práctica:** añadir fechas de vencimiento, filtros, estadísticas y logging al proyecto.
- **Criterio de salida:** localizar en la biblioteca estándar una herramienta adecuada y leer su documentación.

#### U11. Entornos, dependencias y empaquetado (7 lecciones; `unit` propuesto: «Entornos y empaquetado»)

- **Intérpretes y entornos:** qué problema resuelven los entornos virtuales; crear, activar y desactivar `venv` en los principales sistemas.
- **pip y dependencias:** instalar, actualizar, inspeccionar y desinstalar paquetes; versiones y riesgos de instalar globalmente.
- **Dependencias reproducibles:** `requirements.txt` y/o metadatos modernos; fijación de versiones y actualización controlada.
- **Estructura de proyecto:** `src` layout como opción, módulos, pruebas y archivos de configuración.
- **pyproject.toml:** propósito, metadatos, configuración de herramientas y nociones de construcción.
- **Instalar el proyecto:** instalación editable, imports y comandos de ejecución.
- **Configuración:** variables de entorno, valores por defecto, secretos fuera del repositorio y `.env` solo con herramientas apropiadas.
- **Práctica:** convertir el gestor en un proyecto instalable y documentar cómo recrear el entorno.
- **Criterio de salida:** otra persona puede crear un entorno limpio e instalar el proyecto siguiendo el README.
- **Proyecto:** etapa 9 (empaquetado y ejecución reproducible).

#### U12. Git y colaboración (8 lecciones; `unit` propuesto: «Git y colaboración»)

- **Conceptos:** repositorio, working tree, staging, commit y remoto.
- **Flujo básico:** `init`, `status`, `add`, `commit`, `log`, `diff`.
- **Ramas:** crear, cambiar, fusionar y borrar ramas.
- **Remotos:** `clone`, `fetch`, `pull`, `push`, `origin` y autenticación.
- **Conflictos:** entender marcadores, resolver, probar y completar el merge.
- **Pull requests:** descripción, alcance pequeño, revisión y respuesta a comentarios.
- **Higiene del repositorio:** `.gitignore`, no versionar secretos, archivos temporales ni entornos virtuales.
- **Commits profesionales:** mensajes claros, cambios pequeños y relación con incidencias.
- **Práctica:** alojar el proyecto en un repositorio remoto, trabajar en una rama y simular una revisión.
- **Criterio de salida:** realizar un flujo rama–commit–push–pull request y resolver un conflicto simple.

#### U13. Testing y calidad automatizada (8 lecciones; `unit` propuesto: «Testing y calidad»)

- **Fundamentos de pruebas:** pruebas unitarias, integración, sistema y aceptación; Arrange–Act–Assert y casos positivos, negativos y límite.
- **unittest o pytest:** elegir un framework principal; sintaxis, descubrimiento y ejecución.
- **Assertions y parametrización:** comprobar resultados, excepciones y múltiples entradas.
- **Fixtures y aislamiento:** preparación y limpieza, datos temporales y estado compartido.
- **Dobles de prueba:** mocks, stubs y fakes; cuándo ayudan y cuándo ocultan problemas.
- **Cobertura:** qué mide, qué no mide y cómo encontrar ramas sin probar.
- **Pruebas de archivos y base de datos:** recursos temporales, bases aisladas y limpieza reproducible.
- **Automatización:** ejecutar tests y checks antes de integrar cambios.
- **Práctica:** cubrir lógica del gestor, persistencia y validaciones; incluir casos límite y pruebas de regresión.
- **Criterio de salida:** escribir pruebas útiles y diagnosticar un fallo de test sin modificarlo para que pase artificialmente.
- **Proyecto:** etapa 6 (pruebas automatizadas).

#### U14. Algoritmos y estructuras de datos para el trabajo junior (8 lecciones; `unit` propuesto: «Algoritmos y estructuras»)

- **Descomposición de problemas:** especificación, ejemplos, casos límite y pseudocódigo.
- **Complejidad:** intuición de Big O (constante, logarítmica, lineal y cuadrática); tiempo frente a memoria.
- **Búsqueda:** lineal y binaria; precondiciones de la búsqueda binaria.
- **Ordenación:** ordenación incorporada, clave de ordenación y estabilidad; cuándo no implementar un algoritmo propio.
- **Estructuras fundamentales:** pila, cola, conjunto, mapa y casos de uso.
- **Recursividad:** caso base, paso recursivo, pila de llamadas y límites.
- **Resolución de ejercicios:** leer especificación, construir ejemplos, implementar, probar y mejorar.
- **Selección de solución:** legibilidad, coste, restricciones y uso de la biblioteca estándar.
- **Práctica:** ejercicios graduados de búsqueda, conteo, agrupación, filtrado y transformación.
- **Criterio de salida:** comparar dos soluciones y explicar su complejidad aproximada.

### Parte III — Desarrollo de aplicaciones

Quedan 51 lecciones en 7 unidades.

#### U15. HTTP, APIs y formatos de intercambio (7 lecciones; `unit` propuesto: «HTTP y APIs»)

- **Fundamentos de redes para desarrolladores:** cliente/servidor, DNS conceptual, URL, puerto y TLS/HTTPS.
- **HTTP:** métodos GET, POST, PUT, PATCH y DELETE; headers, body, códigos de estado y ciclo petición–respuesta.
- **JSON en APIs:** serialización, deserialización, tipos y validación de respuestas.
- **Consumir APIs:** `requests` o `httpx` según el objetivo; timeout, errores y parámetros; no asumir respuestas exitosas ni JSON válido.
- **Autenticación:** API keys y tokens como conceptos; cabeceras, variables de entorno y no exponer secretos.
- **Paginación y límites:** paginación, rate limits, reintentos prudentes y backoff introductorio.
- **Diseño de cliente:** separar el acceso HTTP de la lógica de negocio y probarlo con dobles adecuados.
- **Práctica:** integrar una API pública y mostrar resultados en consola.
- **Criterio de salida:** consumir una API con timeout, manejo de errores y configuración segura.

#### U16. Bases de datos y SQL (8 lecciones; `unit` propuesto: «Bases de datos y SQL»)

- **Modelado relacional:** tablas, filas, columnas, claves primarias y foráneas.
- **SQL esencial:** `SELECT`, `INSERT`, `UPDATE`, `DELETE`, `WHERE`, `ORDER BY` y `LIMIT`.
- **Relaciones:** uno a uno, uno a muchos y muchos a muchos; `JOIN`, integridad referencial y normalización introductoria.
- **Agregaciones:** `COUNT`, `SUM`, `AVG`, `GROUP BY` y `HAVING`.
- **SQLite desde Python:** conexión, cursor, parámetros y transacciones; evitar concatenar entradas en SQL y usar consultas parametrizadas.
- **Esquema y migraciones:** crear tablas, restricciones y evolución controlada del esquema.
- **ORM como herramienta:** qué problema resuelve, modelos, sesiones y consultas; comparar SQL directo con ORM sin ocultar SQL.
- **Pruebas y rendimiento básico:** base temporal, índices introductorios y consultas verificables.
- **Práctica:** migrar el almacenamiento del gestor desde JSON a SQLite.
- **Criterio de salida:** diseñar tablas sencillas, escribir joins y ejecutar consultas seguras desde Python.
- **Proyecto:** etapa 7 (persistencia SQL con SQLite).

#### U17. Construcción de APIs con Python (9 lecciones; `unit` propuesto: «APIs con Python»)

- **Arquitectura mínima de una API:** rutas, controladores/handlers, servicios, repositorios y modelos; separar HTTP de reglas de negocio.
- **Framework:** introducción práctica a FastAPI (o alternativa acordada); instalación, aplicación, servidor de desarrollo y documentación automática.
- **Endpoints y métodos:** rutas, parámetros de ruta, query y body.
- **Validación y esquemas:** modelos de entrada/salida, tipos, campos requeridos y errores de validación.
- **Códigos de estado y errores:** respuestas correctas, recursos inexistentes, conflictos y errores internos.
- **Persistencia:** conectar la API con la capa de servicio y la base de datos.
- **Configuración y seguridad básica:** CORS cuando proceda, secretos, validación, límites de confianza y no filtrar trazas.
- **Pruebas de API:** cliente de pruebas, fixtures y base aislada.
- **Documentación de API:** OpenAPI, ejemplos de petición/respuesta y contrato estable.
- **Práctica:** exponer operaciones CRUD de tareas mediante una API.
- **Criterio de salida:** entregar una API con validación, persistencia, pruebas y documentación de endpoints.
- **Proyecto:** etapa 8 (API HTTP para consultar y gestionar tareas).

#### U18. Concurrencia y asincronía: fundamentos (7 lecciones; `unit` propuesto: «Concurrencia y asincronía»)

- **Proceso, hilo y tarea:** diferencias conceptuales y casos de uso.
- **I/O-bound frente a CPU-bound:** cuándo la concurrencia puede ayudar y cuándo no.
- **async y await:** coroutines, event loop y operaciones cooperativas.
- **Async I/O:** llamadas HTTP o acceso asíncrono con bibliotecas compatibles.
- **Errores y cancelación:** excepciones, timeout y cancelación a nivel introductorio.
- **Threading y multiprocessing:** panorama, límites del GIL según versión/implementación y elección prudente.
- **Criterios de uso:** no introducir asincronía en una aplicación simple sin necesidad medible.
- **Práctica:** comparar llamadas HTTP secuenciales y concurrentes con límites y timeouts.
- **Criterio de salida:** explicar cuándo usar ejecución secuencial, async o procesos, sin prometer mejoras automáticas.

#### U19. Seguridad y robustez para aplicaciones junior (8 lecciones; `unit` propuesto: «Seguridad y robustez»)

- **Principios básicos:** mínimo privilegio, validación, límites de confianza y manejo de secretos.
- **Inyección:** SQL injection y consultas parametrizadas; comandos del sistema y cautelas.
- **Datos sensibles:** no registrar contraseñas ni tokens; configuración fuera del código y rotación conceptual.
- **Contraseñas:** hash con algoritmos especializados y bibliotecas mantenidas; nunca cifrado reversible ni hash rápido genérico.
- **Errores y exposición:** no mostrar stack traces ni detalles internos a clientes.
- **Dependencias:** actualizaciones, vulnerabilidades conocidas y revisión de paquetes.
- **Validación y límites:** tamaño de entrada, tipos, permisos y archivos.
- **Checklist de seguridad:** revisar configuración, secretos, SQL, logs, errores y dependencias.
- **Práctica:** revisión de seguridad básica del gestor/API y corrección de hallazgos didácticos.
- **Criterio de salida:** identificar riesgos comunes y proponer mitigaciones proporcionadas.

#### U20. Logging, observabilidad y configuración de aplicaciones (5 lecciones; `unit` propuesto: «Logging y configuración»)

- **Logging estructurado:** niveles, contexto y mensajes accionables.
- **Configuración por entorno:** desarrollo, pruebas y ejecución; variables de entorno y valores por defecto seguros.
- **Health checks:** disponibilidad básica y comprobación de dependencias.
- **Métricas y trazas: panorama:** qué preguntas responden y cuándo son necesarias.
- **Diagnóstico:** correlacionar petición, logs, errores y pruebas sin registrar información sensible.
- **Práctica:** incorporar configuración y logging coherentes a la API.
- **Criterio de salida:** diagnosticar un fallo simulado a partir de logs útiles.
- **Proyecto:** etapa 9 (configuración, logging y ejecución reproducible).

#### U21. Despliegue y entrega (7 lecciones; `unit` propuesto: «Despliegue y entrega»)

- **Desarrollo frente a producción:** configuración, dependencias, secretos y diferencias operativas.
- **Servidor y proceso:** comando de arranque, puerto, señales y logs.
- **Contenedores: fundamentos:** imagen, contenedor, Dockerfile y variables de entorno; construir una imagen sencilla si el entorno del alumno lo permite.
- **Despliegue:** plataforma sencilla o servidor de prácticas; variables, persistencia y límites del plan gratuito.
- **Migraciones y datos:** preparar esquema, persistencia y copias de seguridad a nivel introductorio.
- **CI básica:** pipeline que instala dependencias y ejecuta lint y tests en cada cambio.
- **Verificación posterior:** comprobar endpoint, logs, configuración y procedimiento de rollback sencillo.
- **Práctica:** desplegar una versión de la API en un entorno accesible o, si no es posible, reproducir el proceso localmente con contenedor.
- **Criterio de salida:** documentar y repetir el proceso de entrega sin depender de pasos ocultos.
- **Proyecto:** etapas 9 y 10 (entrega reproducible y ejecutable).

### Parte IV — Preparación profesional junior

Quedan 21 lecciones numeradas y la unidad de proyecto final U24.

#### U22. Arquitectura, diseño y mantenimiento (7 lecciones; `unit` propuesto: «Arquitectura y diseño»)

- **Separación de responsabilidades:** presentación, dominio, servicios y persistencia.
- **Acoplamiento y cohesión:** dependencias explícitas y límites entre módulos.
- **Principios SOLID: introducción pragmática:** cada principio con ejemplos pequeños y advertencia contra su aplicación mecánica.
- **Patrones habituales:** Repository, Factory y Strategy como herramientas, no recetas.
- **Configuración y dependencias:** inyección sencilla y evitar singletons/globales innecesarios.
- **Refactorización guiada:** detectar duplicación, funciones extensas, dependencias circulares y abstracciones prematuras.
- **Decisiones técnicas:** documentar alternativas, trade-offs y motivos de una elección.
- **Práctica:** revisar la arquitectura del proyecto y justificar una refactorización pequeña.
- **Criterio de salida:** explicar el flujo de una petición desde la ruta hasta la persistencia.

#### U23. Lectura de código ajeno y colaboración en equipo (7 lecciones; `unit` propuesto: «Código ajeno y equipo»)

- **Orientarse en un repositorio:** README, árbol de archivos, configuración, dependencias y tests.
- **Seguir un flujo:** buscar símbolos, referencias, llamadas y puntos de entrada.
- **Investigar un bug:** reproducir, reducir, formular hipótesis y escribir un test de regresión.
- **Issues y tareas:** aclarar requisitos, criterios de aceptación y alcance.
- **Revisiones de código:** feedback concreto, preguntas, riesgos y tono profesional.
- **Comunicación técnica:** describir cambios, bloqueos, incertidumbre y decisiones.
- **Uso responsable de IA:** verificar código generado, tests, licencias, seguridad y comprensión; no aceptar código que el alumno no pueda explicar.
- **Práctica:** trabajar sobre un repositorio didáctico preparado por el agente: localizar un bug, proponer un cambio y redactar una pull request.
- **Criterio de salida:** realizar una modificación acotada en código ajeno y explicar cómo se verificó que funciona.
- **Material adicional pendiente:** preparar el repositorio didáctico que pide la práctica.

#### U24. Proyecto final integrador (unidad de proyecto, sin lecciones numeradas; `unit` propuesto: «Proyecto final»)

- **Enunciado:** completar el gestor de tareas como aplicación Python con API, persistencia y entrega reproducible.
- **Requisitos funcionales mínimos:** crear, consultar, actualizar y eliminar tareas; cada tarea con identificador, título, descripción opcional, estado y fechas relevantes; filtrar por estado y buscar por texto; validar entradas y responder con errores adecuados; persistir en SQLite; exponer API HTTP documentada; proporcionar ejemplos de uso.
- **Requisitos técnicos mínimos:** módulos con responsabilidades claras; entorno y dependencias reproducibles; type hints en interfaces relevantes; formateo y linting configurados; tests unitarios y de integración para rutas críticas; SQL parametrizado o capa ORM bien configurada; logging sin secretos; configuración por entorno; README completo; repositorio Git con historial comprensible; procedimiento de ejecución y despliegue documentado.
- **Entregables:** repositorio; README y guía de instalación; código fuente; tests y evidencia de ejecución; esquema de datos o migraciones; documentación de API y ejemplos; documento breve de decisiones técnicas y limitaciones; demostración o recorrido explicado.
- **Rúbrica orientativa (100 puntos):** funcionalidad 20; diseño, modularidad y legibilidad 15; persistencia y manejo de datos 10; tests y calidad automatizada 15; API, validación y errores 10; seguridad y configuración 10; Git, documentación y reproducibilidad 10; capacidad de explicar y depurar 10. Umbral orientativo: 70/100 y ningún fallo crítico de seguridad, pérdida de datos o imposibilidad de ejecutar.
- **Proyecto:** etapa 10 (entrega final documentada, probada y desplegable).

#### U25. Evaluación de preparación laboral y plan de mejora (7 lecciones; `unit` propuesto: «Evaluación y plan de mejora»)

- **Prueba práctica de Python:** resolver una tarea con colecciones, funciones, errores y tests.
- **Lectura y depuración:** explicar un módulo desconocido y corregir un bug.
- **SQL y API:** consultas, modelado básico y explicación de endpoints.
- **Git y colaboración:** describir un flujo de trabajo y resolver un conflicto conceptual.
- **Entrevista técnica junior:** explicar decisiones, complejidad básica, pruebas y trade-offs.
- **Portfolio:** presentar el proyecto, README, capturas o demo y contribuciones.
- **Plan individual:** priorizar brechas, proponer ejercicios y definir siguiente especialización.
- **Evidencia:** informe de competencias con nivel demostrado, ejemplos, lagunas y plan de 2–4 semanas.

## 4. Etapas pendientes del proyecto longitudinal

| Etapa | Aportación                                                   | Unidades relacionadas | Estado                     |
| ----- | ------------------------------------------------------------ | --------------------- | -------------------------- |
| 1     | Programa de consola con variables y condicionales            | U0–U2                 | Hecha                      |
| 2     | Menú interactivo y operaciones sobre listas y diccionarios   | U3                    | Hecha                      |
| 3     | Código modular con funciones y validación                    | U4 (y refuerzo en U5) | Base hecha; falta robustez |
| 4     | Persistencia en JSON y manejo de archivos                    | U6                    | Pendiente                  |
| 5     | Diseño orientado a objetos cuando aporte valor               | U8                    | Pendiente                  |
| 6     | Pruebas automatizadas                                        | U13                   | Pendiente                  |
| 7     | Persistencia SQL con SQLite                                  | U16                   | Pendiente                  |
| 8     | API HTTP para consultar y gestionar tareas                   | U17                   | Pendiente                  |
| 9     | Configuración, logging, empaquetado y ejecución reproducible | U10, U11, U20 y U21   | Pendiente                  |
| 10    | Entrega final documentada, probada y desplegable             | U21–U24               | Pendiente                  |

En cada etapa habrá que explicar la deuda técnica que aparece y cómo se resuelve, sin reescribir el proyecto completo en cada lección.

## 5. Hitos y evaluación pendientes

| Hito                        | Unidades | Contenido publicado  | Pendiente                                                           |
| --------------------------- | -------- | -------------------- | ------------------------------------------------------------------- |
| H1. Primeros programas      | U0–U2    | 18/18 lecciones      | Evaluación con una tarea nueva y evidencia del alumno               |
| H2. Programas estructurados | U3–U7    | 13/30 lecciones      | 17 lecciones (U5–U7), persistencia y calidad del gestor; evaluación |
| H3. Python intermedio       | U8–U14   | 0/51 lecciones       | 51 lecciones y evaluación                                           |
| H4. Aplicación conectada    | U15–U18  | 0/31 lecciones       | 31 lecciones y evaluación                                           |
| H5. Entrega junior          | U19–U25  | 0/41 lecciones + U24 | 41 lecciones, proyecto final y evaluación                           |

Pendientes de seguimiento del alumno, según `PROGRESO.md`:

- Confirmar sistema operativo y editor.
- Comprobar la versión de Python del equipo del alumno.
- Revisar las autoevaluaciones de las 30 lecciones publicadas cuando el alumno lo solicite.
- Comprobar la validación de entradas no numéricas con `isdigit()` y la lectura de la tabla de seguimiento del gestor.
- Evaluar cada hito (H1–H5) con una tarea nueva, no con preguntas de memoria, y asignar refuerzo si no se alcanza el criterio.

## 6. Reglas que rigen el desarrollo pendiente

El desarrollo debe continuar aplicando `SKILL_DESARROLLO_LECCIONES_PYTHON.md` v1.5 y el orden de `CONTENIDO_CURSO_PYTHON.md`:

- Un bloque de lecciones por respuesta y aviso al terminarlo; no adelantar unidades ni saltar prerrequisitos.
- Cada lección con frontmatter (`title`, `description`, `course: python`, `unit`, `order`), sin códigos en el título ni en el nombre de archivo, y con el nombre público de unidad en `unit` (ADR 0010 y 0015).
- Inicio directo con `h1` y apartados `##`, sin bloques de presentación (ADR 0012); bloques de código con lenguaje declarado (ADR 0016).
- Ejercicios con soluciones ocultas en `<details>` y los cuatro subtítulos de ADR 0007; un único `## Mini-proyecto` por lección con solución oculta (ADR 0008); cierre con «Tu entrega o autoevaluación» y recursos oficiales.
- Comprobar los ejemplos y salidas con Python 3.14.7 (o la versión objetiva vigente) antes de publicar.
- Si una lección aporta un esquema, diseñarlo con Flowsimp y exportarlo como SVG local con texto alternativo, sin gastar créditos de Comfy Cloud (ADR 0009 y skill `recursos-visuales-mcp`).
- Al cerrar cada bloque: actualizar `PROGRESO.md`, registrar la decisión en `MEMORY.md` y, si procede, crear ADR; validar con `npm run lint`, `npm run format:check`, `npm run check` y `npm run build`.

## 7. Estado de la documentación

Al 2026-12-27 la documentación está sincronizada con el estado real: `PROGRESO.md` registra las 30 lecciones, U4 completa y la siguiente lección («Clases de errores»); `AGENT.md`, `MEMORY.md`, `README.md`, `docs/architecture.md`, `docs/pedagogical-methodology.md` y `docs/content-conventions.md` recogen las 30 lecciones, los siete desplegables de Python, los vídeos en cuatro lecciones y ADR 0001–0020, incluida la nueva ADR 0020. Al cerrar cada bloque hay que mantener actualizados esos recuentos y el registro de progreso.

No se necesita una decisión arquitectónica nueva para seguir con el contenido: las rutas, el componente de curso y el desplegable por unidad ya funcionan automáticamente al añadir lecciones con `unit` (ADR 0015). Solo habrá que crear ADR si se toma una decisión nueva de formato, alcance o herramientas, como se hizo con los vídeos en ADR 0020.

## 8. Complementos que no bloquean el cierre del curso

- **Especializaciones opcionales (rutas A–E):** automatización y scripting, backend ampliado, datos, aplicaciones de escritorio y automatización de pruebas/QA. El propio índice indica que no son necesarias para completar el nivel junior general y solo deben abrirse después del núcleo o si el usuario elige una especialización.
- **Vídeos:** hay vídeos en 4 de las 30 lecciones publicadas («Anatomía de un programa», «Variables y asignación», «Tipos primitivos» y «Cadenas de texto») y una guía para replicarlos en `docs/guia-videos-grumpys.md`. El índice maestro no exige vídeo en todas las lecciones para completar el curso; si se quiere extender, quedarían 26 lecciones publicadas sin vídeo y todas las futuras.
- **Ilustraciones y esquemas:** solo cuando aporten claridad, según la skill y el ADR 0009; no son un requisito de cierre.

## 9. Lista de comprobación para dar el curso por finalizado

- [ ] Publicar las 140 lecciones numeradas pendientes (U5–U23 y U25), en el orden del índice.
- [ ] Publicar el material del proyecto final integrador de U24 con enunciado, requisitos, entregables y rúbrica.
- [ ] Completar las diez etapas del proyecto longitudinal (la 10 es la entrega final).
- [x] Sincronización documental al estado de 30 lecciones y U4 completa (2026-12-27): `PROGRESO.md`, `AGENT.md`, `MEMORY.md`, `README.md`, `docs/architecture.md`, `docs/pedagogical-methodology.md` y `docs/content-conventions.md`; mantener esos recuentos al día al llegar a las 170.
- [ ] Dejar constancia en `MEMORY.md` de cada bloque nuevo y de las decisiones relevantes.
- [ ] Verificar los hitos H1–H5 y las autoevaluaciones cuando haya evidencia del alumno.
- [ ] Mantener todas las validaciones en verde (`lint`, `format:check`, `check` y `build`) y sin contenido ficticio ni relleno.

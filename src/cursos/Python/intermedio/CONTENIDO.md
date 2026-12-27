# Python: Intermedio — Itinerario

**Curso:** `python-intermedio`.\
**Lecciones:** 58 (U8–U15).\
**Prerrequisito:** Python: Iniciación o conocimientos equivalentes.\
**Perfil de salida:** refactorizar programas con clases, usar la biblioteca estándar y herramientas de calidad, trabajar con Git, escribir tests y consumir APIs HTTP con errores controlados.

Los códigos `U` y `L` son internos de este documento. Los nombres públicos de las unidades son los que van entre paréntesis en cada encabezado.

## U8 — Orientación a objetos (8 lecciones)

1. **L8.1 — Objetos y clases:** estado, comportamiento, instancia, atributos y métodos.
2. **L8.2 — Constructor e identidad:** `__init__`, `self`, atributos de instancia y de clase.
3. **L8.3 — Encapsulación práctica:** convenciones públicas y privadas, propiedades y validación de estado.
4. **L8.4 — Composición:** objetos que contienen o colaboran con otros; preferir composición cuando represente mejor el dominio.
5. **L8.5 — Herencia y polimorfismo:** sobrescritura, `super`, sustitución y riesgos de jerarquías rígidas.
6. **L8.6 — Métodos especiales:** `__repr__`, `__str__`, igualdad y orden; implementar solo los necesarios.
7. **L8.7 — Dataclasses y enumeraciones:** `dataclasses`, `field`, `Enum` y modelos de datos.
8. **L8.8 — Diseño orientado a objetos:** responsabilidades, acoplamiento, cohesión y cuándo no crear una clase.

**Práctica y cierre:** modelar `Task`, `TaskList` o servicios del gestor comparando la solución funcional con la orientada a objetos; justificar el uso de clases y diseñar una colaboración simple (etapa 5 del proyecto).

## U9 — Iteradores y generadores (5 lecciones)

1. **L9.1 — Iterables e iteradores:** `iter`, `next`, protocolo de iteración y `StopIteration`.
2. **L9.2 — Generadores:** `yield`, evaluación perezosa y consumo único.
3. **L9.3 — Expresiones generadoras:** diferencias con comprensiones y ahorro de memoria.
4. **L9.4 — Context managers:** `with`, protocolo `__enter__`/`__exit__` y `contextlib`.
5. **L9.5 — Aplicaciones:** procesamiento por lotes, lectura de archivos grandes y gestión de recursos.

**Práctica y cierre:** generador de tareas filtradas y context manager sencillo para medir o gestionar un recurso; explicar cuándo conviene una secuencia perezosa.

## U10 — Biblioteca estándar (7 lecciones)

1. **L10.1 — Fechas y horas:** `datetime`, `date`, `timedelta`, formatos y zonas horarias a nivel introductorio.
2. **L10.2 — Matemáticas y aleatoriedad:** `math`, `statistics`, `random`; azar reproducible frente a seguridad.
3. **L10.3 — Expresiones regulares:** `re`, patrones básicos, grupos y límites; no usarlas si una operación de cadenas es más clara.
4. **L10.4 — Colecciones especializadas:** `Counter`, `defaultdict`, `deque`, `namedtuple` cuando aporte valor.
5. **L10.5 — Utilidades:** `itertools`, `functools`, `operator`, `collections` y `textwrap` en escenarios prácticos.
6. **L10.6 — Procesos y entorno:** `os`, `sys`, `subprocess` con cautela; argumentos, variables de entorno y códigos de salida.
7. **L10.7 — Logging:** niveles, handlers, formato y diferencia entre `logging` y `print`.

**Práctica y cierre:** añadir fechas de vencimiento, filtros, estadísticas y logging al proyecto; localizar en la biblioteca estándar una herramienta adecuada y leer su documentación.

## U11 — Entornos y empaquetado (7 lecciones)

1. **L11.1 — Intérpretes y entornos:** problema que resuelven los entornos virtuales; crear, activar y desactivar `venv` en los principales sistemas.
2. **L11.2 — pip y dependencias:** instalar, actualizar, inspeccionar y desinstalar paquetes; versiones, dependencias directas y transitivas, riesgos de instalar globalmente.
3. **L11.3 — Dependencias reproducibles:** `requirements.txt` y metadatos modernos de proyecto; fijación de versiones y actualización controlada.
4. **L11.4 — Estructura de proyecto:** `src` layout como opción, módulos, pruebas y archivos de configuración.
5. **L11.5 — `pyproject.toml`:** metadatos, configuración de herramientas y nociones de construcción.
6. **L11.6 — Instalar el proyecto:** instalación editable, imports y comandos de ejecución.
7. **L11.7 — Configuración:** variables de entorno, valores por defecto, secretos fuera del repositorio y `.env` solo con herramientas apropiadas.

**Práctica y cierre:** convertir el gestor en un proyecto instalable y documentar cómo recrear el entorno; otra persona debe instalar el proyecto en un entorno limpio siguiendo el README.

## U12 — Git y colaboración (8 lecciones)

1. **L12.1 — Conceptos:** repositorio, working tree, staging, commit y remoto.
2. **L12.2 — Flujo básico:** `init`, `status`, `add`, `commit`, `log` y `diff`.
3. **L12.3 — Ramas:** crear, cambiar, fusionar y borrar ramas.
4. **L12.4 — Remotos:** `clone`, `fetch`, `pull`, `push`, `origin` y autenticación.
5. **L12.5 — Conflictos:** entender marcadores, resolver, probar y completar el merge.
6. **L12.6 — Pull requests:** descripción, alcance pequeño, revisión y respuesta a comentarios.
7. **L12.7 — Higiene del repositorio:** `.gitignore`, no versionar secretos, archivos temporales ni entornos virtuales.
8. **L12.8 — Commits profesionales:** mensajes claros, cambios pequeños y relación con incidencias.

**Práctica y cierre:** alojar el proyecto en un remoto, trabajar en una rama y simular una revisión; completar rama–commit–push–pull request y resolver un conflicto simple.

## U13 — Testing y calidad (8 lecciones)

1. **L13.1 — Fundamentos de pruebas:** unitarias, integración, sistema y aceptación; Arrange–Act–Assert y casos positivos, negativos y límite.
2. **L13.2 — `unittest` o `pytest`:** elegir un framework principal; sintaxis, descubrimiento y ejecución.
3. **L13.3 — Assertions y parametrización:** comprobar resultados, excepciones y múltiples entradas.
4. **L13.4 — Fixtures y aislamiento:** preparación y limpieza, datos temporales y estado compartido.
5. **L13.5 — Dobles de prueba:** mocks, stubs y fakes; cuándo ayudan y cuándo ocultan problemas.
6. **L13.6 — Cobertura:** qué mide, qué no mide y cómo encontrar ramas sin probar.
7. **L13.7 — Pruebas de archivos y base de datos:** recursos temporales, bases aisladas y limpieza reproducible.
8. **L13.8 — Automatización:** ejecutar tests y checks antes de integrar cambios.

**Práctica y cierre:** cubrir lógica del gestor, persistencia y validaciones con casos límite y regresión; escribir pruebas útiles y diagnosticar fallos sin modificar el test para que pase artificialmente (etapa 6 del proyecto).

## U14 — Algoritmos y estructuras (8 lecciones)

1. **L14.1 — Descomposición de problemas:** especificación, ejemplos, casos límite y pseudocódigo.
2. **L14.2 — Complejidad:** intuición de Big O (constante, logarítmica, lineal y cuadrática); tiempo frente a memoria.
3. **L14.3 — Búsqueda:** lineal y binaria; precondiciones de la búsqueda binaria.
4. **L14.4 — Ordenación:** ordenación incorporada, clave y estabilidad; cuándo no implementar un algoritmo propio.
5. **L14.5 — Estructuras fundamentales:** pila, cola, conjunto, mapa y casos de uso.
6. **L14.6 — Recursividad:** caso base, paso recursivo, pila de llamadas y límites.
7. **L14.7 — Resolución de ejercicios:** leer la especificación, construir ejemplos, implementar, probar y mejorar.
8. **L14.8 — Selección de solución:** legibilidad, coste, restricciones y uso de la biblioteca estándar.

**Práctica y cierre:** ejercicios graduados de búsqueda, conteo, agrupación, filtrado y transformación; comparar dos soluciones y explicar su complejidad aproximada.

## U15 — HTTP y APIs (7 lecciones)

1. **L15.1 — Fundamentos de redes:** cliente/servidor, DNS conceptual, URL, puerto y TLS/HTTPS.
2. **L15.2 — HTTP:** métodos GET, POST, PUT, PATCH y DELETE; headers, body, códigos de estado y ciclo petición–respuesta.
3. **L15.3 — JSON en APIs:** serialización, deserialización, tipos y validación de respuestas.
4. **L15.4 — Consumir APIs:** `requests` o `httpx`; timeout, errores y parámetros; no asumir respuestas exitosas ni JSON válido.
5. **L15.5 — Autenticación:** API keys y tokens; cabeceras, variables de entorno y no exponer secretos.
6. **L15.6 — Paginación y límites:** paginación, rate limits, reintentos prudentes y backoff introductorio.
7. **L15.7 — Diseño de cliente:** separar el acceso HTTP de la lógica de negocio y probarlo con dobles adecuados.

**Práctica y cierre:** integrar una API pública y mostrar resultados en consola; consumir una API con timeout, manejo de errores y configuración segura. Cierre del curso.

## Proyecto longitudinal

Continúa el gestor de tareas de Iniciación (o uno equivalente):

5. Diseño orientado a objetos cuando aporte valor (U8).
6. Pruebas automatizadas (U13).
9. Parte de configuración, logging y empaquetado reproducible (U10–U11).

El cierre de Intermedio es un proyecto instalable, con clases razonadas, tests útiles, historial de Git comprensible y un cliente HTTP separado de la lógica y probado con dobles.

## Hitos

- **H3 — Python intermedio (U8–U14):** diseño razonado, herramientas, Git, pruebas y algoritmos básicos.
- **H4 — Consumo de APIs (U15):** cliente HTTP con timeout, errores controlados y configuración segura. Cierre de Intermedio.

Cada hito se evalúa con una tarea nueva, no solo con preguntas de memoria.

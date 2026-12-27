# Python: Iniciación — Itinerario

**Curso:** `python`.\
**Lecciones:** 47 (U0–U7).\
**Perfil de salida:** escribir programas de consola legibles y modulares con variables, control de flujo, colecciones, funciones, manejo de errores, persistencia en archivos y documentación básica.

Los códigos `U` y `L` son internos de este documento. Los nombres públicos de las unidades son los que van entre paréntesis en cada encabezado.

## U0 — Antes de empezar (5 lecciones)

1. **L0.1 — Qué es programar y qué es Python:** programa, algoritmo, lenguaje, intérprete y ejecución; usos y límites; diferencia entre Python, editor, terminal e IDE; aprender con experimentación y errores.
2. **L0.2 — Instalación y comprobación del entorno:** instalar Python 3 estable, comprobar la versión, diferencias entre Windows, macOS y Linux, editor configurado sin convertirlo en el centro del curso.
3. **L0.3 — Terminal y sistema de archivos:** directorio actual, rutas absolutas y relativas, listar y cambiar de carpeta, ejecutar archivos, crear y organizar una carpeta de proyecto.
4. **L0.4 — Primer programa y REPL:** modo interactivo, archivos `.py`, `print()`, comentarios, errores de sintaxis iniciales y ciclo guardar–ejecutar–modificar.
5. **L0.5 — Editor, depuración inicial y hábitos:** indentación, resaltado, autocompletado, terminal integrada, lectura de errores, nombres de archivo y versiones simples.

**Práctica y cierre:** crear `hola.py`, ejecutarlo desde la terminal y explicar cada línea; localizar la carpeta y el intérprete.

## U1 — Primeros Pasos (6 lecciones)

1. **L1.1 — Anatomía de un programa:** sentencias, expresiones, bloques, indentación, orden de ejecución y comentarios.
2. **L1.2 — Variables y asignación:** nombres válidos, `snake_case`, asignación y reasignación, referencias a objetos de forma intuitiva y constantes por convención.
3. **L1.3 — Tipos primitivos:** `int`, `float`, `str`, `bool` y `None`; `type()`, conversión explícita y errores de conversión; dato frente a representación textual.
4. **L1.4 — Operadores:** aritméticos, comparación, lógicos y asignación compuesta; precedencia, paréntesis, `/`, `//` y `%`.
5. **L1.5 — Entrada y salida:** `input()`, `print()`, separadores y finales; conversión de entradas y validación elemental.
6. **L1.6 — Cadenas de texto:** comillas, escapes, concatenación y repetición; índices, longitud, slicing e inmutabilidad; `lower`, `upper`, `strip`, `replace`, `split`, `join`; f-strings y formato de números.

**Práctica y cierre:** calculadora de propinas, conversor de unidades y ficha de usuario; construir un programa de entrada–proceso–salida sin copiar una solución.

## U2 — Control de flujo (6 lecciones)

1. **L2.1 — Valores verdaderos y falsos:** truthiness, comparaciones y condiciones claras.
2. **L2.2 — Condicionales:** `if`, `elif`, `else`, anidamiento y condiciones compuestas; evitar ramas redundantes y condiciones ambiguas.
3. **L2.3 — Bucles `while`:** condición de parada, contadores, acumuladores, bucles infinitos, `break` y `continue`.
4. **L2.4 — Bucles `for`:** iteración sobre cadenas y secuencias; `range`, `enumerate` y `zip` en situaciones sencillas.
5. **L2.5 — Patrones de control:** validación repetida de entrada, menús, búsqueda lineal, centinelas y bucles controlados por eventos de consola.
6. **L2.6 — Depuración del flujo:** trazar valores paso a paso y construir tablas de seguimiento.

**Práctica y cierre:** juego de adivinar número, menú de operaciones y validador de entrada; elegir condicionales o bucles y justificar la condición de terminación.

## U3 — Colecciones de datos (6 lecciones)

1. **L3.1 — Listas:** crear, indexar, recorrer, modificar y cortar; `append`, `extend`, `insert`, `remove`, `pop`, `sort` y `sorted`; copias, aliasing y mutabilidad.
2. **L3.2 — Tuplas y desempaquetado:** inmutabilidad, retorno múltiple y asignación por desempaquetado.
3. **L3.3 — Diccionarios:** clave–valor, acceso seguro con `get`, actualización, borrado e iteración; claves válidas y casos de uso.
4. **L3.4 — Conjuntos:** unicidad, pertenencia y operaciones de unión, intersección y diferencia.
5. **L3.5 — Comprensiones:** listas, diccionarios y conjuntos; cuándo mejoran la legibilidad y cuándo conviene un bucle normal.
6. **L3.6 — Elegir una estructura:** orden, unicidad, acceso por clave y coste intuitivo; estructuras anidadas y modelado de datos sencillo.

**Práctica y cierre:** agenda de contactos, inventario en memoria y análisis de frecuencias; primera versión del gestor de tareas en consola con alta, listado, búsqueda, edición y borrado en memoria (etapa 2 del proyecto).

## U4 — Funciones y diseño modular (7 lecciones)

1. **L4.1 — Definir e invocar funciones:** `def`, llamada, cuerpo, retorno, diferencia entre `print` y `return`, funciones que llaman a otras.
2. **L4.2 — Parámetros y argumentos:** posicionales, nombrados, valores por defecto y orden; mutables como valores por defecto.
3. **L4.3 — Alcance:** variables locales y globales; `global` y estado pasado como argumento.
4. **L4.4 — Descomposición:** responsabilidad única, nombres expresivos, funciones pequeñas, contratos, entradas, salidas, invariantes y casos límite.
5. **L4.5 — Funciones como valores:** funciones de orden superior, `key`, `lambda` solo en casos claros.
6. **L4.6 — Módulos e imports:** módulos propios, `import`, `from`, alias, `if __name__ == "__main__":` y estructura de carpetas.
7. **L4.7 — Paquetes y organización:** paquetes, `__init__.py` cuando corresponde, imports relativos, responsabilidades y dependencias entre módulos.

**Práctica y cierre:** refactorizar el gestor de tareas en módulos y paquete (`gestor_tareas/`) con interfaz, lógica y almacenamiento en memoria; explicar y reutilizar el contrato de una función.

## U5 — Errores y depuración (5 lecciones)

1. **L5.1 — Clases de errores:** errores de sintaxis, ejecución y lógica; leer el traceback desde la última línea hacia el origen.
2. **L5.2 — Excepciones:** `try`, `except`, `else`, `finally`; excepciones comunes; capturar excepciones específicas y evitar `except` genérico silencioso.
3. **L5.3 — Lanzar errores:** `raise`, validación de argumentos, mensajes útiles y excepciones propias de forma introductoria.
4. **L5.4 — Depuración sistemática:** reproducir, aislar, formular hipótesis, inspeccionar y verificar; breakpoints y depurador del editor.
5. **L5.5 — Robustez de entradas:** validación, normalización, límites y mensajes para usuarios; no confundir validar con ocultar errores.

**Práctica y cierre:** endurecer el gestor de tareas frente a entradas vacías, identificadores inexistentes y datos inválidos; diagnosticar un traceback y elegir qué excepción manejar.

## U6 — Archivos y formatos de datos (6 lecciones)

1. **L6.1 — Rutas y archivos:** `pathlib`, rutas portables, existencia y creación de directorios.
2. **L6.2 — Lectura y escritura:** `open`, modos, UTF-8, `with` y cierre seguro; texto, líneas, añadir y sobrescribir.
3. **L6.3 — CSV:** `csv.reader`, `DictReader`, `writer`, cabeceras, delimitadores, datos faltantes y normalización.
4. **L6.4 — JSON:** `json.load`, `loads`, `dump` y `dumps`; tipos compatibles, indentación, codificación y errores de formato.
5. **L6.5 — Persistencia del proyecto:** cargar al iniciar y guardar al modificar; archivo inexistente, vacío, corrupto y versiones básicas del esquema.
6. **L6.6 — Serialización y límites:** diferencia entre serializar y guardar objetos arbitrarios; no cargar datos no confiables con `pickle`.

**Práctica y cierre:** añadir persistencia JSON al gestor y exportación CSV (etapa 4 del proyecto); leer y escribir datos estructurados sin perder información ante errores comunes.

## U7 — Calidad y documentación (6 lecciones)

1. **L7.1 — PEP 8 y legibilidad:** nombres, espacios, líneas, imports y organización.
2. **L7.2 — Docstrings y comentarios:** propósito, parámetros, retorno, excepciones y decisiones no obvias; comentar el porqué, no repetir el código.
3. **L7.3 — Type hints:** anotaciones de variables, parámetros y retornos; `list[str]`, `dict`, uniones y tipos básicos; no validan en ejecución.
4. **L7.4 — Herramientas de calidad:** formateador y linter (como Ruff), configuración y resolución de advertencias entendiendo su causa.
5. **L7.5 — Refactorización:** mejorar estructura sin cambiar comportamiento; duplicación, complejidad, nombres y funciones demasiado grandes.
6. **L7.6 — README:** objetivo, requisitos, instalación, ejecución, ejemplos y limitaciones.

**Práctica y cierre:** aplicar formato, linting, anotaciones y README al gestor; dejar un repositorio que otra persona pueda ejecutar siguiendo instrucciones.

## Proyecto longitudinal

Gestor de tareas personales en consola:

1. Programa con variables y condicionales (Iniciación).
2. Menú interactivo con listas y diccionarios (Iniciación, U3).
3. Código modular con funciones y validación (Iniciación, U4; se refuerza en U5).
4. Persistencia en JSON y manejo de archivos (Iniciación, U6).

El cierre del curso es el gestor de tareas persistente, documentado y con calidad revisada. Las etapas 5–10 se desarrollan en Intermedio y Avanzado.

## Hitos

- **H1 — Primeros programas (U0–U2):** scripts propios con variables, entrada/salida y control de flujo.
- **H2 — Programas estructurados (U3–U7):** gestor de tareas modular, persistente y documentado. Cierre de Iniciación.

Cada hito se evalúa con una tarea nueva, no solo con preguntas de memoria.

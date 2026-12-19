# Progreso del curso de Python

Registro visible del itinerario descrito en [CONTENIDO_CURSO_PYTHON.md](CONTENIDO_CURSO_PYTHON.md) y la [skill de autoría](SKILL_DESARROLLO_LECCIONES_PYTHON.md). Se actualiza al cerrar cada grupo de lecciones; no es contenido publicado.

- **Última actualización:** 2026-12-18.
- **Versión del índice:** 1.1.
- **Modo de trabajo:** desarrollo completo por bloques de lecciones, con aviso al terminar cada bloque y autoevaluación con soluciones ocultas (ADR 0007).
- **Versión objetivo:** Python 3.14 (ejemplos, errores, bucles y depuración comprobados con 3.14.7 en el entorno de desarrollo).

## Registro de lecciones

| Unidad                     | Lección                                | Estado                      | Evidencia recibida | Dificultades |
| -------------------------- | -------------------------------------- | --------------------------- | ------------------ | ------------ |
| Antes de empezar           | Qué es programar y qué es Python       | pendiente de autoevaluación | ninguna            | sin datos    |
| Antes de empezar           | Instalación y comprobación del entorno | pendiente de autoevaluación | ninguna            | sin datos    |
| Antes de empezar           | Terminal y sistema de archivos         | pendiente de autoevaluación | ninguna            | sin datos    |
| Antes de empezar           | Primer programa y REPL                 | pendiente de autoevaluación | ninguna            | sin datos    |
| Antes de empezar           | Editor, depuración inicial y hábitos   | pendiente de autoevaluación | ninguna            | sin datos    |
| Primeros Pasos             | Anatomía de un programa                | pendiente de autoevaluación | ninguna            | sin datos    |
| Primeros Pasos             | Variables y asignación                 | pendiente de autoevaluación | ninguna            | sin datos    |
| Primeros Pasos             | Tipos primitivos                       | pendiente de autoevaluación | ninguna            | sin datos    |
| Primeros Pasos             | Operadores                             | pendiente de autoevaluación | ninguna            | sin datos    |
| Primeros Pasos             | Entrada y salida                       | pendiente de autoevaluación | ninguna            | sin datos    |
| Primeros Pasos             | Cadenas de texto                       | pendiente de autoevaluación | ninguna            | sin datos    |
| Control de flujo           | Valores verdaderos y falsos            | pendiente de autoevaluación | ninguna            | sin datos    |
| Control de flujo           | Condicionales                          | pendiente de autoevaluación | ninguna            | sin datos    |
| Control de flujo           | Bucles while                           | pendiente de autoevaluación | ninguna            | sin datos    |
| Control de flujo           | Bucles for                             | pendiente de autoevaluación | ninguna            | sin datos    |
| Control de flujo           | Patrones de control                    | pendiente de autoevaluación | ninguna            | sin datos    |
| Control de flujo           | Depuración del flujo                   | pendiente de autoevaluación | ninguna            | sin datos    |
| Colecciones de datos       | Listas                                 | pendiente de autoevaluación | ninguna            | sin datos    |
| Colecciones de datos       | Tuplas y desempaquetado                | pendiente de autoevaluación | ninguna            | sin datos    |
| Colecciones de datos       | Diccionarios                           | pendiente de autoevaluación | ninguna            | sin datos    |
| Colecciones de datos       | Conjuntos                              | pendiente de autoevaluación | ninguna            | sin datos    |
| Colecciones de datos       | Comprensiones                          | pendiente de autoevaluación | ninguna            | sin datos    |
| Colecciones de datos       | Elegir una estructura                  | pendiente de autoevaluación | ninguna            | sin datos    |
| Funciones y diseño modular | Definir e invocar funciones            | pendiente de autoevaluación | ninguna            | sin datos    |

**Bloque de colecciones completado.** El gestor de tareas pasa de tres variables y tres banderas a una estructura de datos real: lista de tuplas, lista de diccionarios con `id` estable, etiquetas con conjuntos, consultas con comprensiones y una primera versión completa en memoria con alta, listado, búsqueda, edición y borrado. Las prácticas previstas en el índice quedan cubiertas: inventario en memoria en «Listas», agenda de contactos en «Diccionarios», análisis de frecuencias en «Comprensiones» y comparación de grupos en «Conjuntos».

**Unidad de funciones iniciada.** A petición expresa se desarrolló «Definir e invocar funciones», primera lección de «Funciones y diseño modular», con `order` 24. Explica `def`, la llamada, el cuerpo, los parámetros básicos, `return` frente a `print` y funciones que llaman a otras. La práctica `funciones.py` y el mini-proyecto `cajero.py` se añaden a las prácticas del curso; el gestor de tareas extrae sus primeras funciones auxiliares (`texto_etiquetas`, `formatear_tarea`, `buscar_por_texto`) sin cambiar su comportamiento. Las salidas se comprobaron con Python 3.14.7. La siguiente lección del índice es «Parámetros y argumentos»; no está desarrollada y se redactará cuando el usuario lo solicite.

## Prerrequisitos pendientes

- Confirmar el sistema operativo y el editor del alumno. Las lecciones ofrecen instrucciones para Windows y para sistemas Unix-like, pero el entorno concreto sigue sin confirmarse.
- Comprobar la versión de Python en el equipo del alumno (`python --version`, `python3 --version` o `py --version`). La instalación guiada se explica en «Instalación y comprobación del entorno».
- Revisar las autoevaluaciones de las veinticuatro lecciones cuando el alumno lo solicite.
- Comprobar con el alumno la validación de entradas no numéricas con `isdigit()` y la lectura de la tabla de seguimiento del gestor de tareas.

## Proyecto acumulado

Ahora aplica. El gestor de tareas se abre en «Valores verdaderos y falsos» con tres tareas y banderas booleanas; decide en «Condicionales»; se vuelve interactivo en «Bucles while» con un menú controlado por centinela; aprende a numerar tareas en «Bucles for»; gana búsqueda lineal y validación de entradas en «Patrones de control»; se traza y corrige en «Depuración del flujo»; en «Colecciones de datos» evoluciona de lista de tuplas a lista de diccionarios con `id` estable, etiquetas con conjuntos, consultas con comprensiones y una primera versión completa del gestor con alta, listado, búsqueda, edición y borrado en memoria; y en «Definir e invocar funciones» estrena sus primeras funciones auxiliares para formatear tareas y buscar por texto.

Prácticas individuales y de cierre de los bloques: `verdad.py`, `panel.py`, `condiciones.py`, `semaforo.py`, `impares.py`, `sesion.py`, `recorridos.py`, `asientos.py`, `patrones.py`, `adivinar.py`, `visitas.py`, `traza.py`, `tablero.py`, `listas.py`, `tuplas.py`, `prestamos.py`, `conteo.py`, `agenda.py`, `conjuntos.py`, `talleres.py`, `comprensiones.py`, `frecuencias.py`, `biblioteca.py`, `gestor.py`, `funciones.py`, `duraciones.py`, `tienda.py`, `calificaciones.py`, `primos.py` y `cajero.py`.

- Funcionalidades: menú con centinela `fin`, alta, listado, búsqueda, edición, borrado, etiquetas, marcado de tareas y resumen; el listado y la búsqueda ya usan funciones auxiliares; sin persistencia.
- Estructura de archivos: carpeta de trabajo `python-curso`, prácticas individuales y copias `*_v1.py` de las lecciones anteriores.
- Persistencia: ninguna.
- Tests: ninguno.
- Comandos de ejecución: `python archivo.py` en Windows, `python3 archivo.py` en macOS/Linux.
- Deuda técnica deliberada: sin persistencia y con la mayor parte de las operaciones todavía dentro del menú; las lecciones siguientes de la unidad extraerán el alta, la edición, el borrado y el resumen a funciones con responsabilidad única y después separarán interfaz, lógica y almacenamiento en módulos.
- Decisiones: versión objetivo fijada en Python 3.14; nombres de archivo en minúsculas y derivados del título; soluciones ocultas con el formato del curso de R (ADR 0007); un único mini-proyecto integrador como cierre de cada lección (ADR 0008); títulos sin códigos de unidad o lección (ADR 0010); lecturas directas sin bloques de presentación (ADR 0012); cada unidad se declara en `unit` con un nombre público y se muestra en su desplegable (ADR 0015); ejemplos con resaltado de sintaxis (ADR 0016).

## Bloque portable

```text
CURSO: Python desde cero hasta nivel junior
VERSIÓN DEL ÍNDICE: 1.1
ÚLTIMA LECCIÓN: Definir e invocar funciones
ÚLTIMA UNIDAD: Funciones y diseño modular
ESTADO: cuatro bloques completos y una lección de la unidad de funciones; lecciones pendientes de autoevaluación
ENTORNO: Windows en el entorno de desarrollo (Python 3.14.7); sistema y editor del alumno sin confirmar
CONCEPTOS DOMINADOS: sin evidencia del alumno todavía
DIFICULTADES: sin datos
PROYECTO: gestor de tareas en consola con lista de diccionarios, ids estables, etiquetas con conjuntos, búsqueda, edición, borrado y resumen; primeras funciones auxiliares (`texto_etiquetas`, `formatear_tarea`, `buscar_por_texto`); sin persistencia
SIGUIENTE: Parámetros y argumentos
INSTRUCCIÓN: continuar aplicando SKILL_DESARROLLO_LECCIONES_PYTHON.md; cerrar cada lección con un mini-proyecto integrador; avisar al terminar cada bloque.
```

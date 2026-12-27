# Cursos de Python

Python se organiza en tres cursos independientes de la colección `courses`:

| Curso             | `id`               | Unidades | Lecciones | Estado                    |
| ----------------- | ------------------ | -------- | --------: | ------------------------- |
| Python: Iniciación | `python`           | U0–U7    |        47 | 30 publicadas             |
| Python: Intermedio | `python-intermedio` | U8–U15   |        58 | En preparación            |
| Python: Avanzado   | `python-avanzado`   | U16–U25  | 65 + U24  | En preparación            |

Cada curso tiene su propia carpeta:

- `iniciacion/CONTENIDO.md` y `iniciacion/PROGRESO.md`
- `intermedio/CONTENIDO.md` y `intermedio/PROGRESO.md`
- `avanzado/CONTENIDO.md` y `avanzado/PROGRESO.md`

`CONTENIDO.md` es el itinerario interno del curso. `PROGRESO.md` guarda el estado real, el proyecto acumulado, los pendientes y el bloque portable. Al desarrollar un curso se leen solo su carpeta, la skill de autoría y las convenciones generales del proyecto.

## Reglas comunes

- Los códigos `U` y `L` son internos: no se publican en títulos, archivos, rutas, lecciones ni registros visibles (ADR 0010).
- Cada lección usa el `id` de su curso en `course` y un `order` que empieza en 1 dentro de ese curso.
- Cada unidad tiene un nombre público sin códigos que se repite en el campo `unit` de todas sus lecciones (ADR 0015).
- El formato de autoría está en `SKILL_DESARROLLO_LECCIONES_PYTHON.md`. Las revisiones se integran con `Revision/SKILL.md`.
- No se publican lecciones sin petición expresa. Al cerrar cada bloque se actualizan `PROGRESO.md`, los recuentos de la documentación y, si hace falta, un ADR.
- Los ejemplos y salidas se comprueban con Python 3.14 antes de publicar.

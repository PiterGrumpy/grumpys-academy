---
name: Revisión de lecciones de Python
description: Integrar en el curso las revisiones propuestas en src/cursos/Python/Revision sin perder contenido útil ni incumplir las convenciones del proyecto
---

## Propósito

Aplicar a una lección publicada del curso de Python una revisión entregada como Markdown en `src/cursos/Python/Revision/`, usando ese documento como base y conservando el contenido válido de la lección actual que la revisión no cubra.

## Cuándo usar

- Cuando aparezca un archivo `.md` nuevo en `src/cursos/Python/Revision/`.
- Cuando el usuario pida integrar una revisión concreta de una lección de Python.

## Regla de entrada

- No crear lecciones, cursos ni unidades nuevas salvo petición expresa.
- Identificar primero la lección existente en `src/content/lessons/` a la que corresponde la revisión. Si no está claro o el archivo no encaja con ninguna lección, preguntar antes de modificar contenido.
- Una revisión no sustituye al índice maestro ni a `src/cursos/Python/SKILL_DESARROLLO_LECCIONES_PYTHON.md`.

## Procedimiento

1. Leer `AGENT.md`, `MEMORY.md` y las convenciones del proyecto: `docs/content-conventions.md`, `docs/pedagogical-methodology.md` y `src/cursos/Python/SKILL_DESARROLLO_LECCIONES_PYTHON.md`.
2. Localizar la lección destino en `src/content/lessons/`. Comprobar su `title`, `course`, `unit`, `order` y nombre de archivo.
3. Leer completos la revisión y la lección actual. Elaborar una lista con:
   - Contenido nuevo que aporta la revisión.
   - Explicaciones, ejemplos, errores, criterios, recursos o matices de la lección actual que la revisión no cubre o cubre peor.
4. Redactar la nueva lección con la estructura y el contenido de la revisión como base principal, sin perder los puntos valiosos detectados en el paso anterior. Evitar duplicar ideas repetidas.
5. Mantener el frontmatter y la identidad de la lección: `title`, `course`, `unit` y `order` se conservan salvo indicación expresa. Se puede actualizar `description` si el enfoque cambia, sin inventar metadatos.
6. Adaptar el resultado a las convenciones del sitio aunque el Markdown de revisión use otro formato:
   - El `h1` va seguido directamente de apartados `##`, sin bloques de presentación (ADR 0012).
   - Los bloques de código declaran lenguaje (`python`, `text`, etc.); las salidas y transcripciones usan `text` (ADR 0016).
   - Las soluciones de ejercicios y mini-proyecto van ocultas en `<details>` con los subtítulos `Resolución`, `Por qué funciona`, `Conceptos utilizados` y `Errores habituales`.
   - El cierre es un único `## Mini-proyecto` con solución oculta, después del resumen y antes de «Tu entrega o autoevaluación» (ADR 0008). Si la revisión coloca el resumen después del mini-proyecto, reordenar ambos sin perder contenido.
   - Mantener los enlaces y recursos reales; no inventar URL ni ejecuciones.
7. Ejecutar o comprobar con Python 3.14 (`py -3` en Windows, `python3` en sistemas Unix-like) todos los ejemplos y salidas que se publiquen. Corregir cualquier diferencia entre la salida real y la mostrada.
8. Formatear la lección con Prettier y validar con:

   ```sh
   npm run lint
   npm run format:check
   npm run check
   npm run build
   ```

   Si `astro check` avisa de IDs duplicados por caché, repetirlo o limpiar `.astro/` y `node_modules/.astro/`.

9. Actualizar la documentación solo si el cambio afecta al estado real del proyecto o a una decisión estable: `AGENT.md` si cambian reglas, `MEMORY.md` si queda una decisión relevante, `PROGRESO.md` solo si cambia el estado del curso. No duplicar instrucciones entre archivos.
10. Una vez integrada y validada la revisión, eliminar el Markdown procesado de `src/cursos/Python/Revision/` para no dejar dos versiones divergentes. Conservar siempre esta skill `SKILL.md`. Si el usuario pide conservar el original, respetarlo.

## Criterios de aceptación

- La lección publicada refleja el contenido de la revisión y conserva lo relevante de la versión anterior que no estaba cubierto.
- El frontmatter sigue siendo válido y respeta las convenciones de unidades, nombres y orden.
- Todas las soluciones están ocultas, los bloques tienen lenguaje y el mini-proyecto es el cierre real.
- Las salidas mostradas coinciden con Python 3.14.7.
- Las cuatro validaciones del proyecto pasan.
- La documentación refleja el estado real y no queda copia del Markdown de revisión ya integrado.

## Referencias

`AGENT.md` §§9, 10, 12 y 17; `docs/content-conventions.md`; `docs/pedagogical-methodology.md`; `src/cursos/Python/SKILL_DESARROLLO_LECCIONES_PYTHON.md`; ADRs 0008, 0012 y 0016.

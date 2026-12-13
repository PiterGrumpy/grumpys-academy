# ADR 0017 — Curso de R completo y cobertura de los ejercicios del PDF

- Estado: aceptada
- Fecha: 2026-12-13

## Contexto

El curso de R se publicó con las tres primeras lecciones, basadas en los tres primeros PDF de Eduard Lara (ADR 0003). El usuario entregó después los cuatro PDF restantes —control de flujo y funciones, funciones avanzadas y manipulación de datos, visualización con ggplot2, y archivos y bases de datos— y pidió continuar el curso hasta la lección 7. Cada PDF incluye conceptos y una lista de ejercicios o una práctica guiada que deben formar parte de la lección correspondiente.

Hasta ahora la regla de autoría de R no decía nada específico sobre los ejercicios del material original. En Python el índice maestro fija el itinerario y la skill de autoría el formato; en R los PDF son la única fuente y no existe un índice equivalente.

## Decisión

1. Completar el curso de R con las lecciones 4 a 7, una por cada PDF restante, con `order` 4 a 7 y sin `unit`: la página del curso mantiene la lista plana (ADR 0015).
2. Cada lección cubre **todos los conceptos y todos los ejercicios** del PDF asociado. Los enunciados se conservan como base, se adaptan al formato del curso y se acompañan de pista, solución oculta y un mini-proyecto propio.
3. Las prácticas guiadas se convierten en ejercicios de la lección; la práctica de archivos y bases de datos se reparte en diez ejercicios que siguen sus pasos.
4. Los ejercicios se amplían o corrigen cuando el guion original contiene errores —por ejemplo, `is.integer()` sobre números escritos como `double` o el rango invertido en la comprobación de primos— en lugar de reproducirlos.
5. Se añaden ilustraciones SVG locales para control de flujo, el pipe de dplyr, los tipos de gráficos y la persistencia de datos, con la misma paleta y texto alternativo que las anteriores (ADR 0009).
6. La regla queda registrada en `AGENT.md`: el curso de R se amplía desde sus PDF y no se omiten ejercicios ni se sustituyen por otros inventados.

## Consecuencias

- El curso de R pasa de tres a siete lecciones y el sitio de veinte a veinticuatro lecciones, con veintiocho páginas generadas.
- La tarjeta del curso de R describe el itinerario completo y ya no solo los primeros pasos.
- Las lecciones 4 a 7 usan `mpg`, `txhousing` y `mtcars`, incluidos en ggplot2, para no depender de paquetes de datos adicionales.
- Los ejercicios requieren paquetes externos (`dplyr`, `tidyr`, `ggplot2`, `readxl`, `xlsx`, `RSQLite`, `plotly`); se indica cómo instalarlos y se comprueba el código sin ejecutarlo en el build, porque R no forma parte del proyecto.
- La memoria y la documentación describen el estado real: siete lecciones de R, no tres.

## Alternativas consideradas

- **Crear un curso nuevo para los PDF 4 a 7:** descartado porque son la continuación natural del mismo itinerario y rompería la numeración y la navegación.
- **Publicar solo los conceptos y dejar los ejercicios fuera:** descartado porque el usuario pidió expresamente cubrir los ejercicios asociados a cada PDF.
- **Copiar literalmente los enunciados y las soluciones del PDF:** descartado porque el formato del curso exige soluciones ocultas, pistas, errores habituales y un mini-proyecto, y porque algunos guiones contienen errores.
- **Usar conjuntos de datos externos en lugar de los incluidos en ggplot2:** descartado para que los ejemplos funcionen sin descargas adicionales.

## Referencias

`src/content/lessons/control-de-flujo-y-funciones.md`, `funciones-avanzadas-y-manipulacion-de-datos.md`, `visualizacion-de-datos-con-ggplot2.md`, `archivos-y-bases-de-datos.md`, `public/images/`, `AGENT.md`, `MEMORY.md` y ADR 0003, 0005, 0009 y 0015.

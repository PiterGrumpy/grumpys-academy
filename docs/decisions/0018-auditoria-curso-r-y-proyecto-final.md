# ADR 0018 — Auditoría del curso de R y proyecto final integrador

- Estado: aceptada
- Fecha: 2026-12-19

## Contexto

El curso «Introducción a R» tenía siete lecciones creadas a partir de los PDF de Eduard Lara, pero no se había contrastado su cobertura frente a un itinerario completo de introducción a R. El documento `docs/writing-block.md` fijó una lista de conceptos por lección, la prohibición de crear lecciones nuevas salvo necesidad estricta y la exigencia de un ejercicio final que integrase todos los aprendizajes.

La auditoría detectó conceptos ausentes o explicados de forma insuficiente —entre ellos tipos con `typeof()`/`class()`, reciclaje de vectores, `NA`/`NULL`/`NaN`, condicionales vectorizados, ámbito, errores y depuración, `apply()`/`Map()`, cadenas, paquetes, `across()`, `pivot_longer()`/`pivot_wider()`, gráficos de líneas, facetas, `theme()`, directorio de trabajo, rutas, archivos de texto y proyectos de RStudio—, además de algunas imprecisiones de código y una duplicidad de operadores lógicos entre las lecciones 1 y 4.

## Decisión

1. Completar los conceptos en las **siete lecciones existentes**, sin crear lecciones nuevas y sin eliminar contenido que ya era correcto. Cada concepto se incorpora en la lección donde encaja de forma natural y se evita repetir explicaciones.
2. Condensar en la lección 4 la recapitulación de operadores lógicos, que ya se explicaban en la lección 1, manteniendo solo su relación con el control de flujo.
3. Sustituir el mini-proyecto de la lección 7 por un **proyecto final integrador** de análisis de ventas de una librería, con Enunciado, Dataset de ejemplo, Objetivos de aprendizaje, Pasos orientativos, Solución explicada y Errores habituales. Cubre crear datos, guardar y leer CSV, explorar, tratar ausentes, filtrar y transformar, función propia, estadísticas descriptivas, dos gráficos con ggplot2 y exportación de resultados, con SQLite opcional. Sigue siendo el único `## Mini-proyecto` de la lección.
4. Actualizar resúmenes y añadir ejercicios graduados en las lecciones donde se incorporan conceptos, con soluciones ocultas y el formato habitual.
5. Comprobar con R 4.6.2 los ejemplos y las salidas añadidos, incluido el script completo del proyecto final. `tidyr` se verificó en una biblioteca temporal porque no está en la biblioteca del sistema.
6. No añadir imágenes ni componentes nuevos: la auditoría es de contenido y las ilustraciones existentes siguen siendo suficientes.

## Consecuencias

- El curso mantiene siete lecciones y una lista plana sin `unit` en la página del curso.
- El número de ejercicios de R aumenta en las lecciones 1, 2, 3, 4, 5, 6 y 7, y la última termina con un proyecto que integra todo el curso.
- `docs/writing-block.md` queda cubierto en todos sus puntos.
- No cambian la arquitectura, los componentes, las dependencias ni el diseño.
- Queda documentado en `AGENT.md` que una auditoría del curso de R se incorpora en las siete lecciones y que el proyecto final vive en la lección 7.

## Alternativas consideradas

- **Crear una octava lección de proyecto final:** descartado porque `docs/writing-block.md` pide no crear lecciones salvo necesidad estricta y la lección 7 ya terminaba con un mini-proyecto; transformarlo evita duplicidad.
- **Repartir los conceptos nuevos en lecciones adicionales por tema:** descartado por las mismas razones y porque habría repetido contenidos ya existentes.
- **Reescribir las siete lecciones completas:** descartado para no eliminar explicaciones correctas ni inflar el curso; se han hecho ampliaciones y correcciones concretas.
- **Pedir paquetes nuevos sin comprobar las salidas:** descartado; todos los ejemplos nuevos y el proyecto final se han ejecutado con R 4.6.2.

## Referencias

`docs/writing-block.md`, `src/content/lessons/introduccion-a-r-y-rstudio.md`, `vectores-y-matrices.md`, `dataframes-y-listas.md`, `control-de-flujo-y-funciones.md`, `funciones-avanzadas-y-manipulacion-de-datos.md`, `visualizacion-de-datos-con-ggplot2.md`, `archivos-y-bases-de-datos.md`, `AGENT.md`, `MEMORY.md` y ADR 0003, 0005, 0008, 0012 y 0017.

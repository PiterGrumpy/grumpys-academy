# ADR 0020 — Vídeos incrustados en cuatro lecciones de Python

- Estado: aceptada
- Fecha: 2026-12-26

## Contexto

Tras la incorporación del primer vídeo de «Anatomía de un programa» (ADR 0019), el usuario publicó tres vídeos más para las lecciones «Variables y asignación», «Tipos primitivos» y «Cadenas de texto» y pidió incrustarlos en las lecciones correspondientes. Las cuatro pertenecen a la unidad «Primeros Pasos» y mantienen el texto completo como alternativa.

La guía de producción de vídeos del curso está en `docs/guia-videos-grumpys.md`. El CSS de `.lesson-video` ya existía en `src/styles/global.css` y no había componente ni campo de frontmatter para vídeos.

## Decisión

1. Incrustar los cuatro vídeos al principio de sus lecciones, justo después del `h1`, dentro de un `div` con la clase `.lesson-video` y un `iframe` de YouTube con `loading="lazy"`, `allowfullscreen`, `referrerpolicy="strict-origin-when-cross-origin"` y un `title` descriptivo.
2. Repetir el marcado en cada lección en lugar de crear un componente, un campo de frontmatter o una colección de vídeos. Con cuatro casos sigue siendo una solución pequeña y evita ampliar el esquema antes de que exista una necesidad más general.
3. Mantener la guía de producción como documento interno en `docs/guia-videos-grumpys.md`, sin publicarla en el sitio.
4. No añadir JavaScript de cliente, dependencias ni cambios en la arquitectura del sitio: el `iframe` es HTML nativo y el CSS ya existía.

### Vídeos y ubicación

| Lección                 | Archivo                                          | Vídeo         |
| ----------------------- | ------------------------------------------------ | ------------- |
| Anatomía de un programa | `src/content/lessons/anatomia-de-un-programa.md` | `E81-xPRXPao` |
| Variables y asignación  | `src/content/lessons/variables-y-asignacion.md`  | `6TXMcyDbH24` |
| Tipos primitivos        | `src/content/lessons/tipos-primitivos.md`        | `RpSahaF24-8` |
| Cadenas de texto        | `src/content/lessons/cadenas-de-texto.md`        | `rGqdW4i7geg` |

## Consecuencias

- Cuatro lecciones de Python muestran su vídeo complementario y conservan todo el texto como alternativa, tanto para quien prefiere leer como para quien no carga el vídeo.
- Cada `iframe` realiza una petición a YouTube solo cuando el navegador lo carga; el resto del sitio sigue siendo estático.
- El marcado de los vídeos se repite en cuatro archivos. Si el número de vídeos crece, conviene evaluar un componente o un campo de frontmatter en `src/content.config.ts`.
- Tres de los cuatro vídeos usan `www.youtube.com/embed` con el parámetro `si` en lugar de `www.youtube-nocookie.com/embed`, a diferencia de ADR 0019. Se documenta el estado real; unificarlos al dominio de privacidad mejorada queda pendiente para una limpieza posterior del contenido.
- No cambian el número de páginas, las dependencias ni el esquema de contenido.

## Alternativas consideradas

- **Crear un componente `LessonVideo` y un campo `video` en el frontmatter:** aplazado. Con pocos vídeos no compensa ampliar el esquema ni añadir un componente que solo se usaría en lecciones sueltas.
- **Enlazar el vídeo sin incrustarlo:** descartado por el usuario, que pidió reproducirlo dentro de la lección.
- **Gestionar los vídeos desde una colección de contenido:** descartado por ser una estructura innecesaria para complementos opcionales de algunas lecciones.
- **Mantener los vídeos como recurso externo fuera de la web:** descartado mientras se quiera ofrecer la versión audiovisual en la propia lección.

## Referencias

`src/content/lessons/anatomia-de-un-programa.md`, `src/content/lessons/variables-y-asignacion.md`, `src/content/lessons/tipos-primitivos.md`, `src/content/lessons/cadenas-de-texto.md`, `src/styles/global.css`, `docs/guia-videos-grumpys.md`, `src/content.config.ts`, `AGENT.md`, `MEMORY.md` y ADR 0019.

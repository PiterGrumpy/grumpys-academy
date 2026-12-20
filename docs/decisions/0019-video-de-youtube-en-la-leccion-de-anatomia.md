# ADR 0019 — Vídeo de YouTube incrustado en la lección de anatomía

- Estado: aceptada
- Fecha: 2026-12-20

## Contexto

La lección «Anatomía de un programa» ya tenía su versión audiovisual publicada en YouTube (`https://youtu.be/E81-xPRXPao`). El usuario pidió incorporarla a la lección correspondiente del curso de Python.

El sitio es estático y `AGENT.md` evita servicios externos salvo solicitud expresa. Hasta ahora ninguna lección incrustaba vídeo y tampoco existía un campo de frontmatter ni un componente para ello.

## Decisión

1. Incrustar el vídeo al principio de `src/content/lessons/anatomia-de-un-programa.md`, justo después del `h1` y antes del primer apartado, mediante un `iframe` nativo de YouTube.
2. Usar el dominio de privacidad mejorada `https://www.youtube-nocookie.com/embed/E81-xPRXPao`, sin el parámetro `si` del enlace compartido.
3. Cargar el `iframe` con `loading="lazy"`, `title` descriptivo, `allowfullscreen` y las políticas habituales de reproducción, para no penalizar la carga inicial y mantener la accesibilidad.
4. Añadir la clase `.lesson-video` en `src/styles/global.css` con proporción 16:9, borde y radio coherentes con las imágenes de las lecciones. Sin JavaScript de cliente, componentes nuevos ni dependencias.
5. Limitar el cambio a esta lección: no se añade un campo de frontmatter ni un componente reutilizable hasta que haya más vídeos que lo justifiquen.

## Consecuencias

- La lección muestra el vídeo en la web y mantiene el texto completo como alternativa.
- El `iframe` realiza una petición a YouTube solo cuando el navegador lo carga; el resto del sitio sigue siendo estático y sin servicios externos.
- No cambian la arquitectura, las dependencias, el esquema de contenido ni el número de páginas.
- Si se incorporan más vídeos, conviene evaluar un componente o un campo de frontmatter para no repetir el marcado y el CSS.

## Alternativas consideradas

- **Enlazar el vídeo sin incrustarlo:** descartado porque el usuario pidió añadirlo a la lección y la reproducción integrada evita salir de la página.
- **Usar `youtube.com/embed`:** descartado por preferir el dominio `youtube-nocookie.com`, que reduce el seguimiento hasta que se inicia la reproducción.
- **Crear un componente `LessonVideo` o un campo `video` en el frontmatter:** descartado por ahora; con un solo vídeo sería una abstracción prematura.
- **Añadir el vídeo también al índice del curso:** descartado porque el índice es una lista de contenidos y no un catálogo de recursos multimedia.

## Referencias

`src/content/lessons/anatomia-de-un-programa.md`, `src/styles/global.css`, `AGENT.md`, `MEMORY.md` y ADR 0012.

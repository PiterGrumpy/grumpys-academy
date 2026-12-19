# Auditoría y mejora del curso Introducción a R – Grumpy's Academy

## Objetivo

Revisar las siete lecciones actuales del curso de Introducción a R y comprobar que incluyen todos los conceptos fundamentales que debería dominar una persona que comienza a programar con R.

Para cada punto de esta lista:

1. Revisar todas las lecciones existentes.
2. Comprobar si el concepto aparece.
3. Evaluar si está suficientemente explicado y acompañado de ejemplos.
4. Si está explicado correctamente, no modificarlo.
5. Si falta o está explicado de forma insuficiente, incorporarlo en la lección más apropiada.
6. Evitar duplicar explicaciones existentes.
7. Mantener el estilo visual, estructura, tono y nivel pedagógico de Grumpy's Academy.

---

## 1. Introducción a R y RStudio

- [ ] Qué es R y para qué se utiliza.
- [ ] Diferencias entre R y RStudio.
- [ ] Instalación de R y RStudio.
- [ ] Diferencia entre consola y editor de scripts.
- [ ] Cómo crear, guardar y ejecutar scripts `.R`.
- [ ] Uso de comentarios con `#`.
- [ ] Variables y asignación mediante `<-` y `=`.
- [ ] Operadores aritméticos: `+`, `-`, `*`, `/`, `^`, `%%` y `%/%`.
- [ ] Operadores de comparación: `==`, `!=`, `>`, `<`, `>=`, `<=`.
- [ ] Operadores lógicos: `&`, `&&`, `|`, `||` y `!`.
- [ ] Diferencia entre `&` y `&&`, y entre `|` y `||`.
- [ ] Tipos básicos: numeric, integer, character, logical y complex.
- [ ] Diferencia entre `typeof()` y `class()`.
- [ ] Conversión de tipos de datos.
- [ ] Funciones básicas de consulta: `print()`, `cat()`, `class()`, `typeof()` y `str()`.

## 2. Vectores y matrices

- [ ] Creación de vectores con `c()`.
- [ ] Generación de secuencias con `:`, `seq()` y `rep()`.
- [ ] Operaciones vectorizadas.
- [ ] Reciclaje de vectores (recycling).
- [ ] Indexación mediante posiciones.
- [ ] Indexación mediante condiciones lógicas.
- [ ] Selección de elementos con índices negativos.
- [ ] Modificación y eliminación de elementos.
- [ ] Operador `%in%`.
- [ ] Funciones `length()`, `sort()`, `unique()`, `rev()` y `which()`.
- [ ] Valores ausentes `NA`.
- [ ] Detección de ausentes mediante `is.na()`.
- [ ] Creación de matrices con `matrix()`.
- [ ] Diferencias entre matrices y vectores.
- [ ] Acceso a filas y columnas.
- [ ] Operaciones matriciales básicas.
- [ ] Transposición con `t()`.
- [ ] Funciones `nrow()`, `ncol()` y `dim()`.
- [ ] Factores con `factor()` y niveles mediante `levels()`.

## 3. Dataframes y listas

- [ ] Creación de dataframes con `data.frame()`.
- [ ] Diferencias entre vectores, matrices, listas y dataframes.
- [ ] Acceso a columnas mediante `$`, `[[ ]]` y `[ ]`.
- [ ] Diferencias entre `[ ]` y `[[ ]]`.
- [ ] Selección de filas y columnas.
- [ ] Filtrado mediante condiciones lógicas.
- [ ] Modificación, creación y eliminación de columnas.
- [ ] Añadir filas y columnas.
- [ ] Funciones `head()`, `tail()`, `dim()`, `names()` y `str()`.
- [ ] Función `summary()`.
- [ ] Identificación de valores ausentes.
- [ ] Diferencias entre `NA`, `NULL`, `NaN`, `Inf` y `-Inf`.
- [ ] Tratamiento básico de valores ausentes.
- [ ] Parámetro `na.rm = TRUE`.
- [ ] Conversión de tipos con `as.numeric()`, `as.character()`, `as.logical()` y `as.factor()`.
- [ ] Creación de listas con `list()`.
- [ ] Acceso a elementos de listas.
- [ ] Listas anidadas.
- [ ] Modificación de elementos de listas.

## 4. Control de flujo y funciones

- [ ] Condicionales `if`, `else` y `else if`.
- [ ] Condicionales vectorizados mediante `ifelse()`.
- [ ] Introducción a `switch()`.
- [ ] Bucle `for`.
- [ ] Bucle `while`.
- [ ] Control de bucles con `break` y `next`.
- [ ] Creación de funciones propias.
- [ ] Argumentos y parámetros.
- [ ] Argumentos con valores por defecto.
- [ ] Uso de `return()`.
- [ ] Argumentos variables mediante `...`.
- [ ] Diferencia entre variables locales y globales (scope).
- [ ] Diferencia entre funciones y scripts.
- [ ] Funciones anónimas y funciones lambda básicas.
- [ ] Errores y advertencias.
- [ ] Diferencia entre `stop()`, `warning()` y `message()`.
- [ ] Depuración básica de código.
- [ ] Lectura e interpretación de mensajes de error.

## 5. Funciones y manipulación de datos

- [ ] Funciones de la familia `apply()`.
- [ ] Diferencias entre `apply()`, `lapply()` y `sapply()`.
- [ ] Introducción a `Map()` o `mapply()`.
- [ ] Manipulación básica de cadenas de texto.
- [ ] Funciones `paste()`, `paste0()`, `substr()` y `nchar()`.
- [ ] Uso básico de expresiones regulares.
- [ ] Manipulación de fechas.
- [ ] Conversión de fechas con `as.Date()`.
- [ ] Formato de fechas con `format()`.
- [ ] Función `Sys.Date()`.
- [ ] Introducción a los paquetes de R.
- [ ] Diferencia entre instalar y cargar un paquete.
- [ ] Uso de `install.packages()` y `library()`.
- [ ] Uso de `package::function()` para llamar funciones.
- [ ] Consulta de documentación mediante `?`, `help()` y `example()`.
- [ ] Introducción a pipes (`|>` y/o `%>%`).
- [ ] Manipulación con `dplyr`.
- [ ] Funciones `select()`, `filter()`, `mutate()`, `arrange()`, `summarise()` y `group_by()`.
- [ ] Función `across()` si encaja con el nivel.
- [ ] Manipulación de datos con `tidyr`.
- [ ] Funciones `pivot_longer()` y `pivot_wider()`.

## 6. Visualización con ggplot2

- [ ] Qué es la gramática de gráficos.
- [ ] Estructura básica de `ggplot()`.
- [ ] Uso de `aes()`.
- [ ] Diferencia entre estética global y estética local.
- [ ] Gráficos de dispersión.
- [ ] Gráficos de barras.
- [ ] Histogramas.
- [ ] Gráficos de líneas.
- [ ] Uso de `geom_point()`, `geom_bar()`, `geom_col()`, `geom_histogram()` y `geom_line()`.
- [ ] Personalización de títulos y etiquetas.
- [ ] Uso de `labs()`.
- [ ] Personalización de colores.
- [ ] Uso de escalas.
- [ ] Introducción a `facet_wrap()` y `facet_grid()`.
- [ ] Modificación de temas mediante `theme()`.
- [ ] Uso de temas predefinidos.
- [ ] Guardado de gráficos mediante `ggsave()`.

## 7. Archivos y bases de datos

- [ ] Concepto de directorio de trabajo.
- [ ] Consulta del directorio con `getwd()`.
- [ ] Cambio de directorio con `setwd()`.
- [ ] Uso de rutas relativas y absolutas.
- [ ] Listado de archivos mediante `list.files()`.
- [ ] Importación de CSV mediante `read.csv()`.
- [ ] Exportación de CSV mediante `write.csv()`.
- [ ] Importación y exportación de Excel.
- [ ] Uso básico de `readxl` y `writexl` u otro paquete equivalente.
- [ ] Importación de archivos de texto.
- [ ] Introducción a conexiones con bases de datos.
- [ ] Conceptos básicos de SQL.
- [ ] Conexión a SQLite.
- [ ] Consulta de datos mediante SQL.
- [ ] Lectura y escritura de tablas.
- [ ] Cierre de conexiones.
- [ ] Introducción a los proyectos de RStudio.
- [ ] Organización de carpetas de un proyecto.

---

## 8. Ejercicio integrador final

Comprobar que el curso incluye un ejercicio final que permita utilizar conjuntamente los conceptos aprendidos.

Si no existe, implementar uno.

El ejercicio debería permitir al alumno:

1. Crear un pequeño conjunto de datos.
2. Guardarlo en un archivo CSV.
3. Importarlo desde R.
4. Explorar su estructura.
5. Identificar y tratar valores ausentes.
6. Filtrar y transformar datos.
7. Crear una función propia.
8. Calcular estadísticas descriptivas sencillas.
9. Crear al menos dos gráficos con ggplot2.
10. Exportar los resultados.

El ejercicio debe tener:

- Enunciado.
- Dataset de ejemplo.
- Objetivos de aprendizaje.
- Pasos orientativos.
- Solución explicada.
- Errores habituales.

---

## 9. Instrucciones importantes para la implementación

- No crear nuevas lecciones salvo que sea estrictamente necesario.
- Priorizar la incorporación de conceptos dentro de las siete lecciones existentes.
- No repetir contenidos que ya estén bien explicados.
- No introducir estadística inferencial, machine learning, regresión avanzada, Shiny ni otros contenidos de nivel intermedio o avanzado.
- Mantener todos los ejemplos ejecutables y correctamente comentados.
- Utilizar ejemplos coherentes y progresivos.
- Explicar el propósito de cada función, no limitarse a mostrar su sintaxis.
- Comprobar que el código de los ejemplos es válido en R.
- Mantener coherencia entre las explicaciones, ejemplos y ejercicios.
- Conservar el diseño y los componentes visuales actuales de Grumpy's Academy.
- No eliminar contenido existente salvo que esté duplicado, sea incorrecto o resulte claramente inadecuado.

## 10. Informe de auditoría

Al terminar, generar un informe con:

1. Conceptos que ya estaban correctamente cubiertos.
2. Conceptos que estaban presentes pero necesitaban ampliación.
3. Conceptos que faltaban y se han incorporado.
4. Lecciones modificadas.
5. Posibles duplicidades detectadas.
6. Problemas de código o explicaciones incorrectas encontrados.
7. Conceptos que se han decidido dejar fuera por exceder el alcance de una introducción a R.

El objetivo final es que el curso sea una introducción completa, coherente y práctica a R, sin inflarlo innecesariamente ni convertirlo en un curso avanzado.

---
title: 'Visualización de datos con ggplot2'
description: 'Crear histogramas, diagramas de dispersión, líneas, barras y cajas con ggplot2, personalizar escalas y temas, dividir en paneles y guardar los gráficos.'
course: r
order: 6
---

# Visualización de datos con ggplot2

Un gráfico bien elegido muestra en segundos lo que una tabla tarda en explicar: cómo se distribuye una variable, si dos variables se relacionan o qué grupo tiene valores más altos. En R, el paquete **ggplot2** es la herramienta más usada para construir gráficos de calidad.

ggplot2 trabaja con una idea sencilla: se declaran los **datos**, se indica qué variable va en cada eje con `aes()` y se añade una **capa geométrica** con una función que empieza por `geom_`. El signo `+` une las capas.

```r
install.packages('ggplot2')
library(ggplot2)
```

![Cuatro paneles con un histograma, un diagrama de dispersión, un diagrama de barras y un diagrama de caja](/images/tipos-de-graficos.svg)

> **Consejo:** los gráficos de esta lección se ejecutan en RStudio, no en la página web. Al ejecutar el código se abre la pestaña **Plots**, donde puedes ampliar, exportar o revisar el resultado.

## La gramática de ggplot2

La estructura básica de un gráfico es siempre la misma:

```r
ggplot(datos, aes(x = variable_x, y = variable_y)) +
  geom_xxx()
```

- `datos` es el dataframe que contiene la información.
- `aes()` —de _aesthetic_, estética— indica qué columna se asigna a cada eje, color, tamaño o forma.
- `geom_xxx()` decide el tipo de marca: puntos, barras, cajas, líneas.

```r
datos = mtcars

grafico = ggplot(datos, aes(x = wt, y = mpg)) +
  geom_point()

print(grafico)
```

Este código crea un diagrama de dispersión con el peso `wt` en el eje X y el consumo `mpg` en el eje Y. Cada punto representa un coche.

El resultado puede guardarse en una variable y añadirle capas después:

```r
grafico = ggplot(datos, aes(x = wt, y = mpg)) +
  geom_point(color = '#0f5c8c')

grafico = grafico + labs(title = 'Peso y consumo')

print(grafico)
```

> **Advertencia:** el signo `+` debe ir al final de la línea anterior o al principio de la siguiente. Si lo olvidas, R ejecuta solo la primera parte y el gráfico queda incompleto.

### Estética global y estética local

La posición de `aes()` decide a qué capas afecta una estética. Dentro de `ggplot(datos, aes(...))` la estética es **global**: vale para todas las capas del gráfico. Dentro de una función `geom_*()`, un `aes()` es **local**: solo modifica esa capa.

```r
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point(aes(color = factor(cyl)))
```

Aquí `x` e `y` son globales y el color es local de la capa de puntos. Si el gráfico tuviera más capas, por ejemplo otra capa de puntos o una línea, el color local no las afectaría. En cambio, esto:

```r
ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point()
```

asigna el color de forma global a todas las capas que usen color. Recuerda además que las propiedades constantes —un color fijo, un tamaño fijo— van **fuera** de `aes()`, mientras que las columnas que se traducen a una estética van **dentro**.

## Histogramas

Un **histograma** representa una única variable continua. Divide el rango de valores en intervalos —**bins**— y dibuja una barra con la frecuencia de cada intervalo. Se crea con `geom_histogram()`.

```r
ggplot(mpg, aes(x = cty)) +
  geom_histogram(binwidth = 1, fill = '#0f766e', color = 'white')
```

`mpg` es un conjunto de datos incluido en ggplot2 con información de consumo de coches. `cty` son las millas por galón en ciudad. `binwidth = 1` fija la anchura de cada intervalo.

Los argumentos de color cambian el aspecto:

- `fill` es el color del interior de las barras.
- `color` es el color del borde.
- `alpha` controla la transparencia, de 0 a 1.
- `bins` indica el número de intervalos; es una alternativa a `binwidth`.

```r
ggplot(mpg, aes(x = cty)) +
  geom_histogram(bins = 15, fill = '#0f766e', color = 'white', alpha = 0.8) +
  labs(
    title = 'Consumo en ciudad',
    x = 'Millas por galón',
    y = 'Número de coches'
  ) +
  theme_minimal()
```

`labs()` añade título y etiquetas; `theme_minimal()` cambia el fondo y la cuadrícula. Un histograma con pocos bins esconde detalles; con demasiados, muestra ruido. Prueba varios valores hasta que la forma sea clara.

## Diagramas de dispersión

Un **diagrama de dispersión** —_scatterplot_— muestra dos variables continuas. Cada fila se convierte en un punto con su coordenada X e Y. Se usa `geom_point()`.

```r
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point(size = 3, alpha = 0.6, color = '#0f5c8c')
```

`size` cambia el tamaño de los puntos y `alpha` su transparencia. La transparencia ayuda cuando muchos puntos se superponen.

También se pueden asignar columnas al color o al tamaño. En ese caso, la estética va **dentro** de `aes()`:

```r
ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl), size = hp)) +
  geom_point(alpha = 0.7)
```

`factor(cyl)` convierte el número de cilindros en una categoría, de modo que ggplot2 use un color distinto para 4, 6 y 8. `size = hp` hace que los coches más potentes tengan puntos más grandes.

Para una escala continua de color se usa `scale_color_gradient()`:

```r
ggplot(mtcars, aes(x = wt, y = mpg, color = hp)) +
  geom_point(size = 3) +
  scale_color_gradient(low = '#0f5c8c', high = '#a16207')
```

## Gráficos de líneas

Un **gráfico de líneas** une los puntos consecutivos de una serie con `geom_line()`. Es el gráfico habitual para mostrar la evolución de una variable a lo largo del tiempo o de otra variable ordenada. Partimos de `economics`, un conjunto de ggplot2 con datos económicos mensuales de Estados Unidos:

```r
ggplot(economics, aes(x = date, y = unemploy)) +
  geom_line(color = '#0f5c8c') +
  labs(
    title = 'Desempleo en Estados Unidos',
    x = 'Fecha',
    y = 'Personas desempleadas'
  ) +
  theme_minimal()
```

`date` es la fecha mensual y `unemploy` el número de personas desempleadas. `geom_line()` conecta las observaciones en el orden del eje X, así que conviene que los datos estén ordenados por esa variable; `economics` ya lo está. Para marcar también cada observación se puede añadir `geom_point()` encima de `geom_line()`. Si hay varias series en el mismo dataframe, asigna a `color` o a `group` la columna que identifica cada serie.

## Diagramas de barras

Un **diagrama de barras** representa una variable discreta: cuenta cuántas veces aparece cada categoría. Se crea con `geom_bar()`.

```r
ggplot(mpg, aes(x = class)) +
  geom_bar(fill = '#6d28d9')
```

`class` es el tipo de coche —compacto, mediano, todoterreno—. ggplot2 cuenta las filas de cada categoría y dibuja una barra con esa frecuencia.

Para comparar dos variables discretas se asigna una de ellas al relleno:

```r
ggplot(mpg, aes(x = class, fill = drv)) +
  geom_bar()
```

Cada barra se divide en segmentos según el tipo de tracción `drv`. También se pueden fijar colores con `scale_fill_manual()`:

```r
ggplot(mpg, aes(x = class, fill = drv)) +
  geom_bar() +
  scale_fill_manual(values = c('#0f5c8c', '#0f766e', '#a16207'))
```

### Alturas ya calculadas con `geom_col()`

`geom_bar()` cuenta cuántas filas hay en cada categoría y no necesita una columna para la altura. Cuando ya tienes una columna con los totales calculados, usa `geom_col()`, que toma el valor indicado en `y` como altura de cada barra:

```r
ventas = data.frame(
  producto = c('A', 'B', 'C'),
  total = c(120, 80, 150)
)

ggplot(ventas, aes(x = producto, y = total)) +
  geom_col(fill = '#6d28d9')
```

Cada barra llega a la altura de `total` sin contar filas. Si usas `geom_bar()` con `y = total`, ggplot2 sigue intentando contar observaciones, así que el resultado no es el esperado; para alturas ya calculadas corresponde `geom_col()`.

## Diagramas de caja

Un **diagrama de caja** —_boxplot_— resume la distribución de una variable numérica por grupos. La caja central abarca el 50 % de los datos, entre el primer cuartil y el tercer cuartil. La línea interior es la mediana. Los bigotes se extienden hasta los valores no atípicos y los puntos sueltos señalan valores atípicos.

```r
ggplot(mtcars, aes(x = factor(cyl), y = mpg)) +
  geom_boxplot()
```

El eje X es una categoría —4, 6 u 8 cilindros— y el eje Y la variable numérica. Se generan tres cajas, una por grupo.

Se puede rellenar cada caja con un color distinto:

```r
ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = factor(cyl))) +
  geom_boxplot() +
  labs(
    title = 'Consumo según cilindros',
    x = 'Cilindros',
    y = 'Millas por galón',
    fill = 'Cilindros'
  ) +
  theme_minimal()
```

Los temas `theme_minimal()`, `theme_light()` y `theme_dark()` cambian el fondo y la cuadrícula sin modificar los datos. Elige uno y mantenlo en todos los gráficos de un mismo informe.

> **Advertencia:** para usar un boxplot, el eje X debe ser una categoría o un factor. Si pasas una columna numérica directamente, ggplot2 puede tratarla como continua y dibujar un solo grupo. `factor(cyl)` evita esa ambigüedad.

## Distribución de dos variables

Cuando hay muchos puntos, un diagrama de dispersión puede saturarse. Para ver dónde se concentran los datos se usa `geom_bin2d()`, que divide el plano en rectángulos y colorea cada uno según su número de observaciones.

```r
ggplot(txhousing, aes(x = sales, y = volume)) +
  geom_bin2d() +
  scale_fill_gradient(low = '#e6f1f8', high = '#0f5c8c')
```

`txhousing` es otro conjunto incluido en ggplot2 con ventas de viviendas en Texas. La escala de color va de tonos claros, para poca densidad, a tonos oscuros, para mucha.

Otra opción son las curvas de nivel de densidad con `geom_density_2d()`:

```r
ggplot(txhousing, aes(x = sales, y = volume)) +
  geom_point(alpha = 0.2) +
  geom_density_2d(color = '#a16207')
```

Las líneas unen zonas con la misma densidad estimada. Combinar puntos y curvas ayuda a ver la forma general sin perder las observaciones individuales.

> **Advertencia:** `txhousing` contiene valores ausentes en `sales` y `volume`. ggplot2 elimina esas filas y muestra un aviso; añade `na.rm = TRUE` a las capas si prefieres ocultarlo.

## Escalas de los ejes

Además de las escalas de color, ggplot2 ofrece escalas para los ejes. `scale_x_continuous()` y `scale_y_continuous()` permiten cambiar el nombre del eje, las marcas (`breaks`) y el rango visible:

```r
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  scale_x_continuous(name = 'Peso (1000 lb)', breaks = seq(2, 5, 0.5)) +
  scale_y_continuous(name = 'Millas por galón')
```

`name` equivale a la etiqueta que se pondría con `labs()` y `breaks` indica las posiciones de las marcas del eje. Para variables categóricas se usan `scale_x_discrete()` o `scale_y_discrete()`. Cada estética tiene su familia de escalas: `scale_color_*` para el color, `scale_fill_*` para el relleno, `scale_size_*` para el tamaño, etc.

## Dividir el gráfico en paneles con facetas

Las **facetas** dividen un gráfico en varios paneles, uno por grupo o por combinación de grupos, manteniendo una escala común para comparar. Son una alternativa a dibujar un gráfico distinto para cada grupo.

`facet_wrap()` coloca los paneles de una variable en una cuadrícula que se ajusta al espacio:

```r
ggplot(mpg, aes(x = cty)) +
  geom_histogram(binwidth = 2) +
  facet_wrap(~ drv)
```

`facet_grid()` organiza los paneles en filas y columnas: a la izquierda de `~` va la variable de las filas y a la derecha la de las columnas:

```r
ggplot(mpg, aes(x = cty, y = hwy)) +
  geom_point() +
  facet_grid(drv ~ year)
```

Si solo quieres dividir por una variable con `facet_grid()` deja el otro lado con un punto: `facet_grid(drv ~ .)` crea filas por tipo de tracción. Por defecto todos los paneles comparten las mismas escalas; el argumento `scales = 'free'` permite que cada uno ajuste las suyas.

## Personalizar temas con `theme()`

Además de los temas predefinidos como `theme_minimal()`, la función `theme()` permite modificar elementos concretos del aspecto sin cambiar los datos ni las escalas. Se aplica después del tema base:

```r
ggplot(mpg, aes(x = class, fill = drv)) +
  geom_bar() +
  labs(
    title = 'Tipos de coche por tracción',
    x = 'Tipo de coche',
    y = 'Número de coches',
    fill = 'Tracción'
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = 'bold', size = 14),
    axis.text.x = element_text(angle = 45, hjust = 1),
    legend.position = 'bottom'
  )
```

`plot.title` controla el título, `axis.text.x` las etiquetas del eje X y `legend.position` la posición de la leyenda. `element_text()` ajusta propiedades del texto como negrita (`face = 'bold'`), tamaño (`size`) o inclinación (`angle`), y `hjust = 1` alinea las etiquetas giradas. Puedes consultar todos los elementos disponibles con `?theme`.

## Límites y dimensiones

Para hacer **zoom** en una zona del gráfico se usa `coord_cartesian()`:

```r
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  coord_cartesian(xlim = c(2, 4), ylim = c(15, 25))
```

`coord_cartesian()` recorta la vista, pero no elimina los datos del cálculo. Es útil para ampliar una región sin que cambien las escalas ni se pierdan observaciones.

La proporción entre los ejes se ajusta con `coord_fixed()`. El argumento `ratio` indica cuántas unidades del eje Y corresponden a una del eje X:

```r
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  coord_fixed(ratio = 1 / 3)
```

Con `ratio = 1/3`, una unidad del eje X ocupa el triple que una del eje Y. Por defecto la proporción es 1:1.

> **Advertencia:** `xlim()` y `ylim()` dentro de una escala eliminan las filas fuera del rango antes de calcular; `coord_cartesian()` solo recorta la vista. Si quieres hacer zoom sin alterar los cálculos, usa `coord_cartesian()`.

## Gráficos interactivos con plotly

El paquete **plotly** convierte un gráfico de ggplot2 en una versión interactiva: al pasar el ratón se ven los valores, se puede ampliar una zona, desplazarse y descargar la imagen.

```r
install.packages('plotly')
library(plotly)

grafico = ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point()

ggplotly(grafico)
```

`ggplotly()` recibe el gráfico creado con ggplot2 y devuelve un objeto interactivo. En RStudio se abre en el panel **Viewer**; también se puede guardar como página HTML.

> **Consejo:** la web de este curso es estática y no ejecuta R, así que los gráficos interactivos no se incrustan aquí. El código funciona en tu equipo y puedes exportar el resultado a HTML para compartirlo.

## Guardar un gráfico

`ggsave()` guarda el último gráfico o el que se indique. El formato se deduce de la extensión:

```r
ggsave('consumo.png', width = 6, height = 4, dpi = 300)
ggsave('consumo.pdf', width = 6, height = 4)
```

- `width` y `height` se miden en pulgadas por defecto.
- `dpi` controla la resolución en imágenes de mapa de bits.
- `plot = grafico` permite guardar un objeto concreto si no es el último que se mostró.

También puedes usar el botón **Export** del panel **Plots** de RStudio para guardar como imagen o PDF.

> **Advertencia:** la ruta del archivo es relativa al directorio de trabajo. Comprueba con `getwd()` dónde se está guardando y usa una ruta completa si quieres elegir otra carpeta.

## Resumen

- ggplot2 construye gráficos con datos, `aes()` y una capa `geom_`.
- La estética de `ggplot()` es global; la de cada `geom_*()` es local de esa capa.
- `geom_histogram()` representa una variable continua por intervalos.
- `geom_point()` relaciona dos variables continuas; color y tamaño pueden mapearse a columnas.
- `geom_line()` conecta observaciones ordenadas, útil para series temporales.
- `geom_bar()` cuenta categorías; `geom_col()` usa alturas ya calculadas.
- `geom_boxplot()` compara distribuciones por grupos.
- `geom_bin2d()` y `geom_density_2d()` muestran la distribución conjunta de dos variables.
- `scale_x_continuous()`, `scale_y_continuous()`, `scale_color_*` y `scale_fill_*` ajustan ejes y colores.
- `facet_wrap()` y `facet_grid()` dividen el gráfico en paneles por grupos.
- `theme_minimal()` y `theme()` eligen y personalizan el aspecto del gráfico.
- `coord_cartesian()` hace zoom y `coord_fixed()` ajusta la proporción entre ejes.
- `ggplotly()` añade interactividad y `ggsave()` exporta el gráfico.

## Ejercicios

### Ejercicio 1. Histograma de consumo (aplicación)

Reproduce un histograma del conjunto `mpg` con la variable `cty` en el eje X. Usa intervalos de anchura 1, relleno verde y borde negro.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```r
library(ggplot2)

ggplot(mpg, aes(x = cty)) +
  geom_histogram(binwidth = 1, fill = 'green', color = 'black')
```

El gráfico muestra en el eje X los valores de `cty` y en el eje Y cuántos coches tienen cada consumo. La mayoría se concentra entre 15 y 20 millas por galón.

#### Por qué funciona

`ggplot()` declara el dataframe y la variable del eje X. `geom_histogram()` agrupa los valores en intervalos de anchura 1 y dibuja una barra por intervalo. `fill` colorea el interior y `color` el borde.

#### Conceptos utilizados

- `ggplot()` y `aes()`.
- `geom_histogram()`.
- `binwidth`, `fill` y `color`.

#### Errores habituales

- Poner `cty` entre comillas dentro de `aes()`: ggplot2 espera el nombre de la columna.
- Usar `geom_bar()`: contaría valores discretos, no intervalos de una variable continua.
- Confundir `fill` con `color`: uno rellena y el otro dibuja el borde.

</details>

### Ejercicio 2. Barras por fabricante (integración)

A partir de `mpg`, crea un diagrama de barras con el fabricante `manufacturer` en el eje X. Colorea cada barra según el número de cilindros `cyl`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```r
ggplot(mpg, aes(x = manufacturer, fill = factor(cyl))) +
  geom_bar()
```

Cada barra cuenta los coches de un fabricante y se divide en segmentos según `cyl`. El eje X muestra los nombres de los fabricantes y el eje Y la frecuencia.

#### Por qué funciona

`geom_bar()` cuenta las filas de cada valor de `manufacturer`. Al asignar `fill = factor(cyl)`, ggplot2 añade un color por cada categoría de cilindros y apila los segmentos dentro de la barra. `factor()` convierte el número en una categoría discreta.

#### Conceptos utilizados

- `geom_bar()` para variables discretas.
- `fill` dentro de `aes()`.
- `factor()` para tratar números como categorías.

#### Errores habituales

- Poner `fill = 'blue'` dentro de `aes()`: se interpretaría como una columna inexistente.
- Usar `geom_col()` sin una columna de alturas: no dibujaría las frecuencias.
- Olvidar `factor()`: la leyenda podría tratarse como una escala continua.

</details>

### Ejercicio 3. Dispersión de ventas y volumen (aplicación)

Con el conjunto `txhousing`, dibuja un diagrama de dispersión con `sales` en el eje X y `volume` en el eje Y. Usa puntos azules con transparencia para que se vean las zonas de mayor concentración.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```r
ggplot(txhousing, aes(x = sales, y = volume)) +
  geom_point(color = 'blue', alpha = 0.3)
```

El gráfico muestra una relación creciente: a más ventas, mayor volumen total. La transparencia revela dónde se acumulan los puntos.

#### Por qué funciona

`geom_point()` dibuja un punto por fila con las coordenadas `sales` y `volume`. `color` fija el color de todos los puntos porque está fuera de `aes()`, y `alpha` reduce la opacidad para que las superposiciones no oculten la densidad.

#### Conceptos utilizados

- `geom_point()`.
- Estéticas fijas fuera de `aes()`.
- Transparencia con `alpha`.

#### Errores habituales

- Escribir `alpha = 30` en lugar de un valor entre 0 y 1.
- Poner `color` dentro de `aes()` sin una columna: ggplot2 buscaría una variable llamada `blue`.
- Usar `geom_line()`: uniría los puntos en el orden de las filas, que no representa una serie temporal.

</details>

### Ejercicio 4. Líneas, columnas, facetas y tema personalizado (integración)

1. Con `economics`, dibuja `unemploy` frente a `date` con `geom_line()`, añade el título «Desempleo en Estados Unidos» y etiquetas legibles en los ejes con `labs()`.
2. Crea `ventas = data.frame(producto = c('A', 'B', 'C'), total = c(120, 80, 150))` y representa las alturas con `geom_col()`.
3. Con `mpg`, haz un histograma de `cty` con `binwidth = 2` dividido en paneles por `drv` usando `facet_wrap(~ drv)`. Después crea un diagrama de dispersión de `cty` frente a `hwy` con `facet_grid(drv ~ year)`.
4. Personaliza un diagrama de barras de `class` relleno por `drv` con `theme_minimal()` y `theme()`: título en negrita, etiquetas del eje X giradas 45 grados y leyenda en la parte inferior.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```r
library(ggplot2)

ggplot(economics, aes(x = date, y = unemploy)) +
  geom_line(color = '#0f5c8c') +
  labs(
    title = 'Desempleo en Estados Unidos',
    x = 'Fecha',
    y = 'Personas desempleadas'
  )

ventas = data.frame(
  producto = c('A', 'B', 'C'),
  total = c(120, 80, 150)
)

ggplot(ventas, aes(x = producto, y = total)) +
  geom_col(fill = '#6d28d9')

ggplot(mpg, aes(x = cty)) +
  geom_histogram(binwidth = 2) +
  facet_wrap(~ drv)

ggplot(mpg, aes(x = cty, y = hwy)) +
  geom_point() +
  facet_grid(drv ~ year)

ggplot(mpg, aes(x = class, fill = drv)) +
  geom_bar() +
  labs(
    title = 'Tipos de coche por tracción',
    x = 'Tipo de coche',
    y = 'Número de coches',
    fill = 'Tracción'
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = 'bold', size = 14),
    axis.text.x = element_text(angle = 45, hjust = 1),
    legend.position = 'bottom'
  )
```

#### Por qué funciona

En el primer gráfico, `geom_line()` une las observaciones mensuales en el orden de `date`, que ya está ordenada. En el segundo, `geom_col()` usa directamente la columna `total` como altura porque los totales ya están calculados; no es necesario contar filas. `facet_wrap(~ drv)` crea un panel por tipo de tracción en una cuadrícula, mientras que `facet_grid(drv ~ year)` cruza las filas de `drv` con las columnas de `year`. En el último gráfico, `fill = drv` dentro de `ggplot()` es una estética global que se aplica a todas las barras y capas; `theme_minimal()` establece el aspecto base y `theme()` sobrescribe solo el título, las etiquetas del eje X y la posición de la leyenda.

#### Conceptos utilizados

- `geom_line()` para series temporales.
- `geom_col()` para alturas ya calculadas.
- `facet_wrap()` y `facet_grid()`.
- Estética global en `ggplot()`.
- `theme_minimal()` y personalización con `theme()` y `element_text()`.

#### Errores habituales

- Usar `geom_bar()` en el gráfico de ventas: contaría filas en lugar de usar `total` como altura; corresponde `geom_col()`.
- Escribir `facet_wrap(drv)` sin la virgulilla: la fórmula correcta es `facet_wrap(~ drv)`.
- Poner `theme()` antes de `theme_minimal()`: el tema predefinido puede sobrescribir los ajustes; aplica primero el tema base y después las personalizaciones.
- Poner `color = 'bold'` en `theme()`: el título se modifica con `plot.title = element_text(face = 'bold')`.

</details>

## Mini-proyecto: informe visual de coches

Crea un script `informe_coches.R` que genere cuatro gráficos a partir de `mtcars` y guarde uno de ellos como imagen.

1. Un histograma de `mpg` con intervalos de anchura 5, relleno verde azulado y título «Consumo de los coches».
2. Un diagrama de dispersión de `wt` frente a `mpg`, con el color según `factor(cyl)`, puntos de tamaño 3 y transparencia 0.7.
3. Un diagrama de caja de `mpg` por `factor(cyl)`, con relleno por cilindros y `theme_minimal()`.
4. Un diagrama de barras del número de coches por `factor(cyl)`.
5. A partir del gráfico de dispersión, crea `dispersion_zoom` con `coord_cartesian(xlim = c(2, 4), ylim = c(15, 25))`.
6. Guarda el histograma como `consumo.png` con `ggsave()`.

**Criterios de aceptación:** los cuatro gráficos tienen título y ejes legibles; el color distingue los grupos de cilindros; `dispersion_zoom` recorta la vista sin eliminar datos; el archivo `consumo.png` se crea en el directorio de trabajo.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```r
library(ggplot2)

datos = mtcars

histograma = ggplot(datos, aes(x = mpg)) +
  geom_histogram(binwidth = 5, fill = '#0f766e', color = 'white') +
  labs(
    title = 'Consumo de los coches',
    x = 'Millas por galón',
    y = 'Número de coches'
  ) +
  theme_minimal()

dispersion = ggplot(datos, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3, alpha = 0.7) +
  labs(
    title = 'Peso y consumo',
    x = 'Peso (1000 lb)',
    y = 'Millas por galón',
    color = 'Cilindros'
  ) +
  theme_minimal()

cajas = ggplot(datos, aes(x = factor(cyl), y = mpg, fill = factor(cyl))) +
  geom_boxplot() +
  labs(
    title = 'Consumo por número de cilindros',
    x = 'Cilindros',
    y = 'Millas por galón',
    fill = 'Cilindros'
  ) +
  theme_minimal()

barras = ggplot(datos, aes(x = factor(cyl))) +
  geom_bar(fill = '#6d28d9') +
  labs(
    title = 'Coches por número de cilindros',
    x = 'Cilindros',
    y = 'Número de coches'
  ) +
  theme_minimal()

dispersion_zoom = dispersion +
  coord_cartesian(xlim = c(2, 4), ylim = c(15, 25))

print(histograma)
print(dispersion)
print(cajas)
print(barras)
print(dispersion_zoom)

ggsave('consumo.png', plot = histograma, width = 6, height = 4, dpi = 300)
```

#### Por qué funciona

Cada gráfico declara `datos` y una estética distinta según la variable que quiere mostrar. El histograma usa una variable continua; la dispersión cruza dos variables y añade color por grupo; la caja compara la distribución de `mpg` entre cilindros; las barras cuentan categorías. `coord_cartesian()` recorta la vista del gráfico de dispersión sin modificar los datos que se usaron para calcularlo. `ggsave()` exporta el objeto `histograma` al archivo indicado.

#### Conceptos utilizados

- `ggplot()`, `aes()` y capas `geom_*`.
- `geom_histogram()`, `geom_point()`, `geom_boxplot()` y `geom_bar()`.
- Estéticas fijas y estéticas mapeadas.
- `labs()`, `theme_minimal()` y `coord_cartesian()`.
- Exportación con `ggsave()`.

#### Errores habituales

- Poner `fill = factor(cyl)` fuera de `aes()`: se aplicaría un color fijo, no uno por grupo.
- Usar `coord_cartesian()` con valores que dejan fuera todos los puntos: el gráfico aparecería vacío.
- Guardar con `ggsave()` antes de crear el gráfico: no hay nada que exportar.
- Reutilizar el mismo nombre de objeto para todos los gráficos y perder los anteriores.

</details>

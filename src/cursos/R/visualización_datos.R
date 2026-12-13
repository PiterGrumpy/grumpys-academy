library('ggplot2')
library('ggplot2movies')


# Ejercicio 1. Reproducir este gráfico de tipo histograma, que proviene del dataset MPG.
# En el ejeX tenemos la variable cty, y en el ejeY el numero de veces que se repiten los valores de cty.

datos = mpg
grafico = ggplot(datos, aes(x = cty)) + geom_histogram(binwidth = 1, fill = 'green', color = 'black')
print(grafico)

# Ejercicio 2. Reproducir a partir del dataset mpg, el siguiente gráfico.
# Los valores de constructores están categorizados según el valores de cyl,
# y mostramos la frecuencia con la que se repiten los valores constructores

grafico2 = ggplot(datos, aes(x = manufacturer, fill = factor(cyl))) + geom_bar()
print(grafico2)

# Ejercicio 3. Reproducir el siguiente grafico a partir del dataset txhousing, donde se comparan dos variables:
# Sales y Volume, que son numéricas y continuas.

datos2 = txhousing
grafico3 = ggplot(datos2, aes(x = sales, y = volume)) + geom_point(color = 'blue', shape = 0.3)
print(grafico3)
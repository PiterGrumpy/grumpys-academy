library(dplyr)
library(nycflights13)
library(tidyr)
library(data.table)
# Ejercicio 1.
# Ordena los siguientes datos de calificaciones de estudiantes en diferentes materias
# Usa tidyr para transformar los datos en un formato más estructurado


datos <- data.frame(
  estudiantes = c("Ana", "Luis", "Carlos"),
  matematicas_fisica = c("80,85", "75,90", "95,88"),
  historia_literatura = c("78,92", "85,87", "90,80")
)

print(datos)

datos2 <- separate(datos, matematicas_fisica, c("matematicas", "fisica"), sep=",")
datos_definitivo <- separate(datos2, historia_literatura, c("historia", "literatura"), sep=",")
print(datos_definitivo)

# Ejercicio 2.
# Haz lo mismo que el ejercicio 1 pero con pipes

datos_pipe <- separate(datos, matematicas_fisica, c("matematicas", "fisica"), sep=",") %>% separate(historia_literatura, c("historia", "literatura"), sep=",")
print(datos_pipe)

# Ejercicio 3.
# Transforma el siguiente dataframe en una tabla de 3 columnas, producto, mes y ventas

datos = data.frame(producto = c("Manzanas", "Bananas", "Naranjas"),
                   enero = c(100, 150, 130),
                   febrero = c(110, 140, 130),
                   marzo = c(105, 155, 125))
nuevos_datos = gather(datos, Mes, Ventas, enero:marzo)
print(nuevos_datos)

# Ejercicio 4.
# Del siguiente conjunto de datos de empleados, filtra aquellos con un salario mayor a 50,000
# y que trabajen en el departamento de "Ventas"


empleados = data.frame(
  nombre = c("Ana", "Luis", "Carlos", "Sofía", "Pedro"),
  departamento = c("Ventas", "IT", "Ventas", "RRHH", "Ventas"),
  salario = c(60000, 45000, 52000, 48000, 70000)
)

empleados_filtrados = filter(empleados, salario > 50000, departamento == "Ventas")
print(empleados_filtrados)


# Ejercicio 5.
# Obtén el mismo resultado pero usando pipes

empleados_pipe = filter(empleados, salario > 50000) %>% filter(departamento == "Ventas")
print(empleados_pipe)

# Ejercicio 6.
# Del dataframe empleados selecciona sólo las columnas nombre y salario del mismo conjunto de datos.


nuevos_empleados = data.frame(nombre = empleados["nombre"], salario = empleados["salario"])
print(nuevos_empleados)

# Ejercicio 7.
# Crea una nueva columna en el dataframe empleados que represente el 10% del salario, mediante la función mutate()

empleados_bonus = mutate(empleados, bonus = salario * 0.1)
print(empleados_bonus)

# Ejercicio 8.
# Calcula el salario promedio por departamento de los empleados, agrupando y resumiendo datos con group_by() y summarise()

promedio_salarios <- empleados %>%
  group_by(departamento) %>%
  summarise(salario_promedio = mean(salario))

print(promedio_salarios)


# Ejercicio 9.
# Ordena los empleados por salario de mayor a menor, mediante la función arrange()

empleados_ordenados = arrange(empleados, desc(salario))
print(empleados_ordenados)


# Ejercicio 1. Realiza el código para verificar si un numero es par o impar

isEven = function(number){
  if((number %% 2) == 0){
    print(paste("El número ", number, "es par"))
  }else{
    print(paste("El número", number, "es impar"))
  }
}

isEven(5)
isEven(6)

# Ejercicio 2. Verifica si el valor de una variable es un numero o un carácter
t_variable = function(variable) {
  if(typeof(variable) == "character") {
    print(paste("La variable ", variable, " es un caracter"))
  } else if (typeof(variable) == "double") {
    print(paste("La variable ", variable, " es un número"))
  }
}

t_variable(2)
t_variable("HOla")

# Ejercicio 3. Dado un vector con 3 valores numéricos, calcular cual es el valor máximo, utilizando if, else if, else

maximo = function(nums){
  if(nums[1] > nums[2]){
    if(nums[1] > nums[3]){
      print(paste("El número más grande es ", nums[1]))
    }else {
      print(paste("El número más grande es ", nums[3]))
    }
  }else if(nums[2] > nums[3]){
    print(paste("El número más grande es ", nums[2]))
  }else{
    print(paste("El número más grande es ", nums[3]))
  }
}

maximo(c(2,4,7))
maximo(c(2,4,3))
maximo(c(9,4,7))

# Ejercicio 4. Crear una función que calcule la media de dos números pasados como parámetros

media = function(num1, num2){
  return(mean(c(num1, num2)))
}

print(media(1,5))


# Ejercicio 5. Crear una función que sume todos los elementos de una matriz suma, pasada por parámetro

suma_matriz = function(mtx){
  return(sum(mtx))
}

matriz = matrix(1:9, byrow = T, nrow = 3)
print(matriz)
print(suma_matriz(matriz))

# Ejercicio 6. Crea una función que calcule el área de un rectángulo. Si no se proporcionan los valores de ancho y alto, la función debe usar valores por defecto de 5.

area_rectangulo = function(alto = 5, ancho = 5){
  return(alto*ancho)
}

print(area_rectangulo())
print(area_rectangulo(3,6))

# Ejercicio 7. Crea una función que reciba una nota y devuelva si el estudiante aprobó (>= 5) o suspendió.

resultado_nota = function(nota){
  return(nota >= 5)
}


mostrar_resultado = function(nota){
  if(resultado_nota(nota)){
    print("El estudiante ha aprobado")
  }else {
    print("El estudiante ha suspendido")
  }
}

mostrar_resultado(6)
mostrar_resultado(4)

# Ejercicio 8. Crea una función que calcule el factorial de un numero

factorial = function(num){
  factorial = 1
  while (num > 1){
    factorial = factorial * num
    num = num - 1
    
  }
  return(factorial)
}

print(factorial(5))

# Ejercicio 9. Crea una función que reciba un número indefinido de parámetros y calcule su producto.

producto = function(...) {
  current = 1
  for(i in list(...)) {
    current = current * i
  }
  return(current)
}

print(producto(2,3))
print(producto(2,3,4))


# Ejercicio 10. Crea una función llamada es_primo que reciba un número entero como entrada y devuelva TRUE si el número es primo o FALSE si no lo es.
# Usa un bucle para generar un vector llamado primos que contenga todos los números primos entre 1 y 100.


es_primo = function(num){
  if(is.integer(num) & num > 0){
    if(num == 2) return(TRUE)
    for (i in 2:floor(sqrt(num))){
      if(num %% i == 0) return(FALSE)
    }
  }else{
    return(FALSE)
  }
  return(TRUE)
}

primos = c()

for (i in 1:100) {
  if (es_primo(i)) {
    primos <- c(primos, i)
  }
}

print(primos)
---
title: 'Operadores'
description: 'Aritméticos, comparación, lógicos y asignación compuesta; precedencia, paréntesis, división entera y módulo.'
course: python
unit: 'Primeros Pasos'
order: 9
---

# Operadores

<div class="lesson-video">
  <iframe
    src="https://www.youtube.com/embed/hVUxoUN4mjc?si=AAGRB1zBFKK02gHA"
    title="Vídeo: Operadores"
    loading="lazy"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    referrerpolicy="strict-origin-when-cross-origin"
    allowfullscreen
  ></iframe>
</div>

## ¿Qué es un operador?

Imagina que estás organizando material para una clase. Puedes sumar lápices, repartirlos en cajas, comprobar si tienes suficientes o decidir si una tarea está terminada. Para expresar esas operaciones usamos **operadores**.

Un operador es un símbolo o una palabra que combina uno o varios valores —llamados _operandos_— y produce un resultado. Por ejemplo, en `2 + 3`, el símbolo `+` es el operador y `2` y `3` son los operandos.

En esta lección conocerás los operadores aritméticos, de comparación y lógicos, además de la asignación compuesta. Son herramientas que utilizaremos constantemente y que preparan el terreno para las condiciones y los bucles.

## 1. Operadores aritméticos: hacer cálculos

Son los operadores que ya conoces de las matemáticas. Trabajan principalmente con valores numéricos.

| Operador | Nombre          | Ejemplo  | Resultado |
| -------- | --------------- | -------- | --------- |
| `+`      | Suma            | `2 + 3`  | `5`       |
| `-`      | Resta           | `7 - 2`  | `5`       |
| `*`      | Multiplicación  | `3 * 4`  | `12`      |
| `/`      | División        | `8 / 2`  | `4.0`     |
| `//`     | División entera | `7 // 2` | `3`       |
| `%`      | Módulo o resto  | `7 % 2`  | `1`       |
| `**`     | Potenciación    | `2 ** 3` | `8`       |

Prueba este código:

```python
print('Suma:', 2 + 3)
print('Resta:', 7 - 2)
print('Multiplicación:', 3 * 4)
print('División:', 8 / 2)
print('División entera:', 7 // 2)
print('Resto:', 7 % 2)
print('Potencia:', 2 ** 3)
```

Salida esperada:

```text
Suma: 5
Resta: 5
Multiplicación: 12
División: 4.0
División entera: 3
Resto: 1
Potencia: 8
```

**Un detalle importante:** el operador `/` siempre devuelve un número decimal (`float`), incluso cuando la división es exacta. Por eso `8 / 2` produce `4.0`. Si necesitas el cociente entero, utiliza `//`.

### División entera y módulo: repartir y calcular lo que sobra

Estos dos operadores se entienden muy bien con un ejemplo cotidiano:

- `total // tamano` responde: «¿Cuántos grupos completos puedo formar?».
- `total % tamano` responde: «¿Cuántos elementos quedan sin agrupar?».

Imagina que tienes 23 bolígrafos y quieres guardar 5 en cada caja:

```python
boligrafos = 23
por_caja = 5

cajas = boligrafos // por_caja
sueltos = boligrafos % por_caja

print('Cajas llenas:', cajas)
print('Bolígrafos sueltos:', sueltos)
```

Salida esperada:

```text
Cajas llenas: 4
Bolígrafos sueltos: 3
```

Puedes comprobar que el reparto es correcto reconstruyendo el total:

```python
print(cajas * por_caja + sueltos)
```

El resultado debe ser `23`: cuatro cajas con cinco bolígrafos cada una, más tres bolígrafos sueltos. **Comprobar los cálculos** reconstruyendo el total ayuda a detectar errores.

Esta pareja de operadores también es muy útil para convertir unidades. Por ejemplo, para transformar 135 minutos en horas y minutos, podemos dividir entre 60 y quedarnos con el resto:

```python
minutos_totales = 135
horas = minutos_totales // 60
minutos = minutos_totales % 60

print(f'{horas} horas y {minutos} minutos')
```

Resultado: `2 horas y 15 minutos`.

> **Consejo:** `//` y `%` sirven para agrupar, repartir y separar unidades. No los confundas con una operación de redondeo de importes o precios.

## 2. Precedencia: ¿qué operación se hace primero?

Cuando una expresión contiene varios operadores, Python necesita saber en qué orden calcularlos. No los ejecuta simplemente de izquierda a derecha: sigue unas reglas de **precedencia**.

Por ejemplo:

```python
print(2 + 3 * 4)
print((2 + 3) * 4)
```

Salida:

```text
14
20
```

En la primera expresión, Python multiplica primero `3 * 4` y después suma `2`. En la segunda, los paréntesis indican que debe resolver `2 + 3` antes de multiplicar.

Como orientación, recuerda este orden general:

1. Paréntesis: `()`.
2. Potenciación: `**`.
3. Signos unarios, como `-x`.
4. Multiplicación, división, división entera y módulo: `*`, `/`, `//`, `%`.
5. Suma y resta: `+`, `-`.
6. Comparaciones: `==`, `!=`, `<`, `>`, `<=`, `>=`.
7. Operadores lógicos: `not`, `and`, `or`.

Los operadores del mismo nivel suelen evaluarse de izquierda a derecha, salvo la potenciación, que se agrupa de derecha a izquierda. Los paréntesis no cambian el tipo de resultado: solo agrupan y alteran el orden de evaluación. No necesitas memorizar ahora una tabla enorme: cuando el orden no resulte evidente, utiliza paréntesis.

**Buena práctica:** escribe la expresión para que otra persona pueda entenderla de un vistazo. Los paréntesis no solo sirven para cambiar el cálculo; también hacen explícita tu intención.

## 3. Operadores de comparación: hacer preguntas

Los operadores de comparación permiten comparar dos valores. El resultado siempre es un booleano: `True` o `False`.

| Operador | Significado   | Ejemplo  | Resultado |
| -------- | ------------- | -------- | --------- |
| `==`     | Igual que     | `3 == 3` | `True`    |
| `!=`     | Distinto de   | `3 != 4` | `True`    |
| `<`      | Menor que     | `2 < 5`  | `True`    |
| `>`      | Mayor que     | `2 > 5`  | `False`   |
| `<=`     | Menor o igual | `3 <= 3` | `True`    |
| `>=`     | Mayor o igual | `4 >= 5` | `False`   |

Veamos algunos ejemplos:

```python
edad = 20

print('¿Tiene 20 años?', edad == 20)
print('¿Es menor de edad?', edad < 18)
print('¿Tiene una edad distinta de 30?', edad != 30)
```

Resultado:

```text
¿Tiene 20 años? True
¿Es menor de edad? False
¿Tiene una edad distinta de 30? True
```

### No confundas `=` con `==`

Esta diferencia es fundamental:

- `=` es el operador de **asignación**: guarda un valor en una variable.
- `==` es el operador de **comparación**: pregunta si dos valores son iguales.

```python
edad = 20  # Guardamos 20 en edad
print(edad == 20)  # Preguntamos si edad vale 20
```

La comparación muestra `True`. En cambio, escribir `print(edad = 21)` no es una comparación: Python interpreta que intentas pasar un argumento con nombre a `print()` y produce un `TypeError`. Si quieres cambiar la variable, hazlo en una instrucción separada: `edad = 21`.

## 4. Operadores lógicos: combinar respuestas

Las comparaciones permiten formular preguntas sencillas. Los operadores lógicos nos ayudan a combinar varias respuestas para construir condiciones más completas.

Los tres operadores son:

| Operador | Significado | ¿Cuándo devuelve `True`?                        |
| -------- | ----------- | ----------------------------------------------- |
| `and`    | Y           | Cuando las dos partes son verdaderas.           |
| `or`     | O           | Cuando al menos una de las partes es verdadera. |
| `not`    | No          | Cuando invierte el valor lógico.                |

Ejemplo:

```python
muchas_paginas = True
sin_errores = True

print(muchas_paginas and sin_errores)
print(muchas_paginas or sin_errores)
print(not sin_errores)
```

Salida:

```text
True
True
False
```

Puedes pensarlo así:

- `and`: para que se cumpla todo, ambas condiciones deben ser verdaderas.
- `or`: basta con que una de las condiciones sea verdadera.
- `not`: cambia `True` por `False` y `False` por `True`.

Un ejemplo más cercano a un programa:

```python
edad = 22
tiene_entrada = True

puede_entrar = edad >= 18 and tiene_entrada
print('¿Puede entrar?', puede_entrar)
```

La persona puede entrar si tiene al menos 18 años **y**, además, tiene entrada. La salida es:

```text
¿Puede entrar? True
```

Por ahora, utiliza `and`, `or` y `not` con valores booleanos y comparaciones. Más adelante veremos con detalle cómo Python interpreta otros tipos de valores en expresiones lógicas.

> **Nota opcional:** con valores que no son booleanos, `and` y `or` devuelven uno de los operandos en lugar de `True` o `False`. Esa regla depende de los valores verdaderos y falsos y se estudiará en la unidad de control de flujo; por ahora, usa estos operadores con booleanos.

## 5. Asignación compuesta: escribir menos sin cambiar el significado

Imagina que llevas la cuenta de los intentos de un juego. Cada vez que alguien prueba, necesitas sumar uno al contador.

La forma larga sería:

```python
intentos = 0
intentos = intentos + 1
print(intentos)
```

Python permite escribir lo mismo de una forma más breve:

```python
intentos = 0
intentos += 1
print(intentos)
```

El resultado es `1`. La instrucción `intentos += 1` significa: toma el valor actual de `intentos`, súmale uno y guarda el resultado de nuevo en esa variable.

Estas son algunas asignaciones compuestas habituales:

| Forma larga  | Forma corta |
| ------------ | ----------- |
| `x = x + 1`  | `x += 1`    |
| `x = x - 1`  | `x -= 1`    |
| `x = x * 2`  | `x *= 2`    |
| `x = x / 2`  | `x /= 2`    |
| `x = x // 2` | `x //= 2`   |
| `x = x % 2`  | `x %= 2`    |
| `x = x ** 2` | `x **= 2`   |

La forma corta no es una operación distinta: es una manera cómoda de actualizar una variable. Es especialmente útil para contadores y acumuladores.

## 6. Ejemplo guiado: preparar cajas de material

Vamos a combinar varios operadores para resolver un problema completo.

**Problema:** tenemos 23 bolígrafos y queremos guardarlos en cajas de 5. Necesitamos saber cuántas cajas llenamos, cuántos bolígrafos sobran y si hace falta abrir otra caja.

**Paso 1.** Guardamos los datos:

```python
boligrafos = 23
por_caja = 5
```

**Paso 2.** Calculamos las cajas completas y el sobrante:

```python
cajas_llenas = boligrafos // por_caja
sueltos = boligrafos % por_caja
```

**Paso 3.** Preguntamos si queda algún bolígrafo fuera:

```python
necesita_otra_caja = sueltos > 0
```

**Paso 4.** Mostramos los resultados y comprobamos el total:

```python
boligrafos = 23
por_caja = 5

cajas_llenas = boligrafos // por_caja
sueltos = boligrafos % por_caja
necesita_otra_caja = sueltos > 0

print('Cajas llenas:', cajas_llenas)
print('Bolígrafos sueltos:', sueltos)
print('¿Hace falta otra caja?', necesita_otra_caja)
print('Comprobación:', cajas_llenas * por_caja + sueltos)
```

Salida esperada:

```text
Cajas llenas: 4
Bolígrafos sueltos: 3
¿Hace falta otra caja? True
Comprobación: 23
```

Fíjate en cómo colaboran los operadores:

- `//` cuenta los grupos completos.
- `%` calcula lo que queda fuera.
- `>` compara el sobrante con cero y devuelve un booleano.
- `*` y `+` reconstruyen el total para comprobar el cálculo.

**Prueba a cambiar** `boligrafos` por `20`. Antes de ejecutar, predice qué ocurrirá: se llenarán cuatro cajas, no sobrará ningún bolígrafo y la comparación devolverá `False`.

## 7. Laboratorio práctico: experimenta con operadores

Ha llegado el momento de practicar. Crea un archivo llamado `operadores.py` en tu carpeta de proyecto.

### Paso 1. Comprueba los cálculos y la precedencia

Escribe y ejecuta:

```python
print('Precedencia:', 2 + 3 * 4)
print('Con paréntesis:', (2 + 3) * 4)
print('División:', 8 / 2)
print('Entera:', 7 // 2)
print('Resto:', 7 % 2)
```

Los resultados deben ser `14`, `20`, `4.0`, `3` y `1`.

### Paso 2. Prueba la asignación compuesta

Añade:

```python
minutos = 10
minutos += 5
print('Minutos:', minutos)
```

El resultado debe ser `15`.

### Paso 3. Combina división y módulo

Añade:

```python
total = 17
por_grupo = 4

grupos = total // por_grupo
resto = total % por_grupo

print('Grupos:', grupos)
print('Resto:', resto)
print('Comprobación:', grupos * por_grupo + resto == total)
```

Deberías obtener 4 grupos, 1 elemento sobrante y `True` en la comprobación.

### Paso 4. Compara valores

Añade:

```python
print(total == 17, total != 17, not (total == 17))
```

La salida será:

```text
True False False
```

### Paso 5. Compara dos formas de actualizar una variable

Prueba por separado estas dos versiones:

```python
minutos = 10
minutos += 5
print(minutos)
```

```python
minutos = 10
minutos = minutos + 5
print(minutos)
```

Las dos deben mostrar `15`.

**Errores previsibles y pistas:**

- Si `8 / 2` muestra `4` sin decimal, estás usando `//` en lugar de `/`.
- Si el resultado de `2 + 3 * 4` es `20`, sobra algún paréntesis o no se está respetando la precedencia.
- Si la comprobación del paso 3 no da `True`, revisa si multiplicaste y sumaste en el orden correcto.

## 8. Errores frecuentes y cómo encontrarlos

| Si ocurre esto...                                                 | Causa probable                                                    | Cómo solucionarlo                                                                                 |
| ----------------------------------------------------------------- | ----------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| Obtienes `4` en lugar de `4.0`.                                   | Has usado `//` en vez de `/`.                                     | Utiliza `/` si necesitas una división decimal.                                                    |
| Obtienes `20` en lugar de `14`.                                   | Has agrupado la suma antes de multiplicar.                        | Revisa la expresión y sus paréntesis.                                                             |
| Aparece un error al escribir `print(x = 3)`.                      | Has confundido asignación y comparación.                          | Utiliza `x == 3` para comparar o `x = 3` en una instrucción independiente para asignar.           |
| Aparece `TypeError: can only concatenate str (not "int") to str`. | Has sumado texto y número con `+`.                                | Convierte con `str()`, usa una f-string o pasa los valores como argumentos separados a `print()`. |
| El resto no coincide con lo esperado.                             | Has intercambiado `//` y `%`.                                     | Recuerda: `//` cuenta grupos completos y `%` calcula lo que sobra.                                |
| Una expresión lógica no da el resultado esperado.                 | Has interpretado mal `and`, `or` o `not`.                         | Evalúa cada comparación por separado y después combina sus resultados.                            |
| El resultado de una operación no es el tipo que esperabas.        | Los operandos tienen tipos distintos o has elegido otro operador. | Comprueba los valores y sus tipos con `type()`.                                                   |

Cuando una expresión dé un resultado inesperado, divídela en partes y muestra los resultados intermedios con `print()`. Es una forma sencilla de localizar dónde está el problema.

## 9. Buenas prácticas y criterio profesional

- **Regla del lenguaje:** `/` devuelve un decimal; `//` calcula el cociente entero; `%` obtiene el resto. Las comparaciones devuelven booleanos y los operadores tienen precedencia.
- **Convención aceptada:** usa paréntesis cuando el orden no sea evidente de un vistazo y distingue siempre `=` —asignar— de `==` —comparar—.
- **Preferencia de estilo:** prefiere la asignación compuesta para actualizaciones sencillas (`contador += 1`) y nombres descriptivos como `por_caja` y `cajas_llenas`.
- **Decisión de contexto:** `//` y `%` son útiles para repartir, agrupar y convertir unidades, no para redondear importes; comprueba los cálculos reconstruyendo el total.

Escribir `2 + 3 * 4` está bien porque las reglas son estables, pero escribir `(2 + 3) * 4` cuando eso es lo que quieres decir evita que otra persona —incluido tú dentro de una semana— tenga que dudar. Un programa no solo debe funcionar: también debe poder leerse y mantenerse con facilidad.

## 10. Ejercicios

Intenta resolver cada ejercicio antes de abrir la solución. Lo importante es que predigas el resultado y después lo compruebes ejecutando el código.

### Ejercicio 1. Nivel 1 — Comprensión

Predice el resultado de estas expresiones:

1. `9 / 2`
2. `9 // 2`
3. `9 % 2`
4. `2 + 3 * 2`
5. `(2 + 3) * 2`

**Criterio de aceptación:** cinco resultados correctos, incluyendo el decimal de la división.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

1. `9 / 2` → `4.5`.
2. `9 // 2` → `4`.
3. `9 % 2` → `1`.
4. `2 + 3 * 2` → `8`, porque se multiplica antes de sumar.
5. `(2 + 3) * 2` → `10`, porque los paréntesis fuerzan la suma primero.

#### Por qué funciona

`/` conserva la parte decimal, `//` se queda con el cociente entero y `%` devuelve el resto. En la cuarta expresión, la multiplicación tiene más precedencia que la suma; en la quinta, los paréntesis invierten el orden.

#### Conceptos utilizados

- Operadores aritméticos.
- División entera y módulo.
- Precedencia.

#### Errores habituales

- Escribir `4` en lugar de `4.5` en el primer resultado.
- Aplicar `2 + 3` antes que `3 * 2` en el cuarto.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea un archivo llamado `reparto.py`. Con `total = 29` y `por_fila = 6`, calcula cuántas filas completas puedes formar y cuántos elementos quedan sueltos. Muestra también una comprobación que reconstruya el total.

**Criterio de aceptación:** 4 filas, 5 elementos sueltos y comprobación igual a 29.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
total = 29
por_fila = 6

filas = total // por_fila
sueltos = total % por_fila

print('Filas completas:', filas)
print('Elementos sueltos:', sueltos)
print('Comprobación:', filas * por_fila + sueltos)
```

Salida esperada:

```text
Filas completas: 4
Elementos sueltos: 5
Comprobación: 29
```

#### Por qué funciona

`//` da el número de grupos completos y `%` el resto. Multiplicar las filas por el tamaño y sumar el resto recupera el total original.

#### Conceptos utilizados

- División entera y módulo.
- Comprobación de un cálculo con la operación inversa.

#### Errores habituales

- Usar `/` en lugar de `//` y obtener `4.833333333333333`.
- Sumar en lugar de multiplicar en la comprobación.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Corrige este código sin cambiar lo que pretende hacer:

```python
edad = 20
print(edad = 21)
```

El programa debe comprobar primero si la edad es 21 y, después, guardar 21 en la variable.

**Criterio de aceptación:** muestra `False` y después `21`, utilizando comparación y asignación en instrucciones separadas.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
edad = 20
print(edad == 21)

edad = 21
print(edad)
```

Salida esperada:

```text
False
21
```

#### Por qué funciona

La primera instrucción pregunta si la edad vale 21 y devuelve `False`. La segunda asigna `21` a la variable. `==` compara y no modifica el valor; `=` asigna y no muestra nada por sí solo.

#### Conceptos utilizados

- Asignación frente a comparación.
- Reasignación.

#### Errores habituales

- Escribir `print(edad = 21)`: Python lo toma como argumento con nombre y falla con `TypeError`.
- Creer que `==` cambia el valor de `edad`.

</details>

### Reto opcional

Usando solo asignación compuesta, lleva `cantidad` desde 1 hasta 8 en tres líneas como máximo, sin escribir el número 8 directamente.

**Criterio de aceptación:** la última línea muestra `8`.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
cantidad = 1
cantidad *= 2
cantidad *= 4
print(cantidad)
```

Salida esperada:

```text
8
```

#### Por qué funciona

Primero duplicamos `1` y obtenemos `2`. Después multiplicamos por `4` y llegamos a `8`. Cada asignación compuesta toma el valor anterior y guarda el resultado en la misma variable.

#### Conceptos utilizados

- Asignación compuesta.
- Precedencia de las operaciones en pasos separados.

#### Errores habituales

- Escribir `cantidad = cantidad + 3 * 2`: la precedencia daría `7`, no `8`.
- Olvidar actualizar la variable entre operaciones.

</details>

## Integración con el proyecto longitudinal

Todavía no vamos a construir condiciones completas, pero ya tenemos las piezas necesarias para el futuro gestor de tareas:

- Los operadores de comparación nos permitirán comprobar si una tarea está terminada o si una prioridad es mayor que otra.
- Los operadores lógicos nos permitirán combinar requisitos, por ejemplo, comprobar que una tarea está pendiente **y** que tiene prioridad alta.
- La asignación compuesta nos servirá para contar tareas con instrucciones como `contador += 1`.

En la siguiente unidad veremos cómo utilizar estas expresiones para que un programa tome decisiones.

## Resumen

Ideas clave:

- `/` da decimal; `//` da entero; `%` da el resto.
- La multiplicación y la división van antes que la suma y la resta; los paréntesis fuerzan el orden y la potenciación se agrupa de derecha a izquierda.
- `==` compara y devuelve un booleano; `=` asigna.
- `and`, `or` y `not` combinan booleanos.
- `x += 1` es la forma corta de `x = x + 1`; también existen `-=`, `*=`, `/=`, `//=`, `%=` y `**=`.

Comprueba que puedes:

- Calcular grupos completos y resto con `//` y `%`.
- Predecir el resultado de una expresión con precedencia.
- Distinguir `=` de `==` en un `print()`.
- Incrementar un contador con asignación compuesta.

## Mini-proyecto: conversor de unidades

Vamos a crear un programa pequeño que convierta minutos en horas y minutos, y grados Celsius en Fahrenheit. Así practicaremos división entera, módulo, multiplicación, división y suma.

Crea un archivo llamado `conversiones.py`.

**Parte 1. Convertir minutos**

- Define `minutos_totales = 135`.
- Calcula las horas completas usando `// 60`.
- Calcula los minutos restantes usando `% 60`.

**Parte 2. Convertir temperatura**

- Define `grados_c = 25`.
- Calcula Fahrenheit con la fórmula `grados_c * 9 / 5 + 32`.
- Muestra los dos resultados con etiquetas claras.

**Parte 3. Experimenta**

Cambia `minutos_totales` por `120` y comprueba que los minutos restantes pasan a cero.

**Criterios de aceptación:**

- 135 minutos deben dar 2 horas y 15 minutos.
- 25 grados Celsius deben dar 77.0 grados Fahrenheit.
- Con 120 minutos, el resultado debe ser 2 horas y 0 minutos.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
minutos_totales = 135
horas = minutos_totales // 60
minutos = minutos_totales % 60

grados_c = 25
grados_f = grados_c * 9 / 5 + 32

print(f'{minutos_totales} minutos son {horas} horas y {minutos} minutos')
print(f'{grados_c} °C equivalen a {grados_f} °F')
```

Al ejecutar el programa obtendrás:

```text
135 minutos son 2 horas y 15 minutos
25 °C equivalen a 77.0 °F
```

Con `minutos_totales = 120`, la primera línea pasa a ser `120 minutos son 2 horas y 0 minutos`.

#### Por qué funciona

`// 60` cuenta los grupos completos de sesenta minutos y `% 60` recoge el resto. En la fórmula de temperatura, la multiplicación y la división se aplican antes que la suma, y `/` produce un `float`.

#### Conceptos utilizados

- División entera y módulo.
- Precedencia y división con decimales.
- Variables, `print()` y f-strings.

#### Errores habituales

- Usar `/ 60` para las horas: daría `2.25`.
- Escribir `grados_c * 9 / (5 + 32)`: los paréntesis cambian por completo la fórmula.
- Esperar `77` en lugar de `77.0`: la división `/` siempre da decimal.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `conversiones.py` con los valores propuestos y comprueba los resultados de las tres pruebas.
2. Explica por qué `//` y `%` responden a preguntas distintas.
3. Compara tus respuestas con las soluciones ocultas.

Criterios de revisión: uso correcto de los operadores, precedencia, comprensión de la comparación y claridad en las etiquetas de salida.

**Estado:** lección «Operadores», pendiente de autoevaluación. Siguiente lección: «Entrada y salida».

## Recursos

- [Operator precedence — Python Language Reference](https://docs.python.org/3/reference/expressions.html#operator-precedence): tabla oficial de precedencia de operadores.
- [Using Python as a calculator — The Python Tutorial](https://docs.python.org/3/tutorial/introduction.html#using-python-as-a-calculator): ejemplos oficiales de números, división y potencias.

---
title: 'Cadenas de texto'
description: 'Comillas, escapes, índices, slicing, inmutabilidad, métodos de cadenas, f-strings y formato de números.'
course: python
unit: 'Primeros Pasos'
order: 11
---

# Cadenas de texto

<div class="lesson-video">
  <iframe
    src="https://www.youtube.com/embed/rGqdW4i7geg?si=LuJQImkM67itm6M8"
    title="Vídeo: Cadenas de textos"
    loading="lazy"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    referrerpolicy="strict-origin-when-cross-origin"
    allowfullscreen
  ></iframe>
</div>

## 1. ¿Qué es una cadena de texto?

En esta lección vamos a trabajar con uno de los tipos de datos que más vas a utilizar en Python: las **cadenas de texto** (`str`). Ya sabes guardar texto en variables, pedirlo con `input()` y mostrarlo con `print()`. Ahora aprenderás a inspeccionarlo, extraer partes, limpiarlo y transformarlo.

Una **cadena** es una secuencia de caracteres: letras, números, espacios, signos de puntuación y otros símbolos. En Python su tipo es `str`.

Puedes escribir una cadena con comillas simples o dobles. Lo importante es abrirla y cerrarla con el mismo tipo de comillas. En este curso utilizaremos normalmente comillas simples para mantener un estilo coherente.

```python
nombre = 'Ana'
mensaje = '¡Hola, Ana!'
```

Las dos variables contienen cadenas. Las comillas delimitan el texto, pero no forman parte de su contenido.

### Comillas dentro de una cadena

Si el texto contiene comillas dobles, puedes delimitarlo con comillas simples, y al contrario:

```python
print('Dijo "hola"')
print("Hoy es un buen día")
```

Si necesitas incluir dentro del texto el mismo tipo de comilla que lo delimita, puedes **escaparla** con una barra invertida:

```python
print('O\'Reilly')
```

Salida:

```text
O'Reilly
```

La barra invertida permite indicar que esa comilla forma parte del texto y no marca su final.

### Secuencias de escape

La barra invertida, escrita como `\\`, también introduce secuencias especiales. Algunas de las más habituales son:

| Secuencia | Significado     |
| --------- | --------------- |
| `\n`      | Salto de línea  |
| `\t`      | Tabulador       |
| `\'`      | Comilla simple  |
| `\\`      | Barra invertida |

Por ejemplo:

```python
print('Primera línea\nSegunda línea')
print('Nombre:\tAna')
```

Salida:

```text
Primera línea
Segunda línea
Nombre: Ana
```

Fíjate en algo importante: el salto de línea no se produce porque hayamos escrito dos instrucciones `print()`. En el primer caso, es un único texto que contiene el carácter especial `\n`.

## 2. Concatenar y repetir cadenas

Puedes utilizar algunos operadores que ya conoces con las cadenas.

### Concatenación con `+`

El operador `+` une dos cadenas:

```python
saludo = 'Hola'
nombre = 'Ana'

mensaje = saludo + ', ' + nombre
print(mensaje)
```

Salida:

```text
Hola, Ana
```

Los operandos deben ser cadenas. Esta operación produce un error:

```python
total = 'Total: ' + 25
```

Python muestra un `TypeError` porque no puede concatenar directamente un texto y un número:

```text
TypeError: can only concatenate str (not "int") to str
```

Puedes convertir el número con `str()`, aunque para construir mensajes suele ser más cómodo utilizar una f-string:

```python
total = 25
print('Total: ' + str(total))
print(f'Total: {total}')
```

Salida:

```text
Total: 25
Total: 25
```

### Repetición con `*`

El operador `*` repite una cadena un número entero de veces:

```python
print('ja' * 3)
print('-' * 8)
```

Salida:

```text
jajaja
--------
```

En esta operación, un operando es la cadena y el otro es un número entero que indica cuántas repeticiones quieres.

## 3. Índices: acceder a caracteres

Cada carácter de una cadena ocupa una posición llamada **índice**. En Python, los índices empiezan en cero, no en uno.

Observa esta palabra:

```python
palabra = 'Python'

print(palabra[0])
print(palabra[1])
print(palabra[5])
```

Salida:

```text
P
y
n
```

Puedes imaginar la cadena como una fila de posiciones:

| Carácter | P   | y   | t   | h   | o   | n   |
| -------- | --- | --- | --- | --- | --- | --- |
| Índice   | 0   | 1   | 2   | 3   | 4   | 5   |

Por eso, el último índice positivo siempre es la longitud menos uno: `len(palabra) - 1`.

### Índices negativos

También puedes contar desde el final de la cadena utilizando índices negativos:

| Índice   | -6  | -5  | -4  | -3  | -2  | -1  |
| -------- | --- | --- | --- | --- | --- | --- |
| Carácter | P   | y   | t   | h   | o   | n   |

```python
palabra = 'Python'

print(palabra[-1])
print(palabra[-2])
```

Salida:

```text
n
o
```

El índice `-1` representa el último carácter, `-2` el penúltimo y así sucesivamente.

### La función `len()`

La función `len()` devuelve la longitud de una cadena, es decir, cuántos caracteres contiene:

```python
palabra = 'Python'
print(len(palabra))
```

Salida:

```text
6
```

Recuerda: si una cadena tiene seis caracteres, sus índices positivos van de `0` a `5`.

## 4. Slicing: extraer una parte de una cadena

A veces no necesitas toda la cadena, sino solamente un fragmento. Para eso utilizamos el _slicing_ (también llamado rebanado).

Su forma básica es:

```python
cadena[inicio:fin]
```

- `inicio` indica dónde empieza el fragmento y **sí se incluye**.
- `fin` indica dónde termina y **no se incluye**.

Ejemplo:

```python
palabra = 'Python'

print(palabra[0:2])
print(palabra[2:5])
```

Salida:

```text
Py
tho
```

El segundo ejemplo empieza en el índice 2 y llega hasta justo antes del índice 5.

### Omitir el inicio o el final

Puedes dejar vacío uno de los extremos:

```python
palabra = 'Python'

print(palabra[:3])
print(palabra[3:])
print(palabra[:])
```

Salida:

```text
Pyt
hon
Python
```

- `[:3]` toma desde el principio hasta antes del índice 3.
- `[3:]` toma desde el índice 3 hasta el final.
- `[:]` obtiene una copia completa de la cadena.

**Consejo:** si quieres quedarte con las tres primeras letras, escribe `[:3]`. No necesitas contar hasta el último carácter.

Si intentas acceder a un índice que no existe, por ejemplo `palabra[10]`, obtendrás un `IndexError`:

```text
IndexError: string index out of range
```

En cambio, un slice cuyo límite sobrepasa la longitud se ajusta al final de la cadena:

```python
palabra = 'Python'
print(palabra[0:20])
```

Salida:

```text
Python
```

## 5. Las cadenas son inmutables

Esta es una de las ideas más importantes de la lección: las cadenas son **inmutables**. Significa que, una vez creada una cadena, no puedes cambiar directamente uno de sus caracteres.

Este código no funciona:

```python
palabra = 'hola'
palabra[0] = 'H'
```

Python muestra un error parecido a este:

```text
TypeError: 'str' object does not support item assignment
```

No puedes asignar un nuevo valor a una posición de una cadena.

Entonces, ¿cómo podemos cambiar una letra? Creando una cadena nueva a partir de la anterior:

```python
palabra = 'hola'
nueva = 'H' + palabra[1:]

print(palabra)
print(nueva)
```

Salida:

```text
hola
Hola
```

La variable `palabra` conserva el texto original. La expresión `'H' + palabra[1:]` construye otra cadena y la guarda en `nueva`.

Quédate con esta idea: **no modificamos la cadena original; creamos otra cadena con el resultado que necesitamos**. Los métodos que veremos a continuación funcionan de esa misma manera.

## 6. Métodos frecuentes de las cadenas

Un **método** es una operación asociada a un valor. Se utiliza escribiendo un punto después del valor o de la variable, seguido del nombre del método y sus paréntesis.

Por ejemplo, `texto.lower()` aplica el método `lower()` a la cadena almacenada en `texto`.

Estos son algunos de los métodos más útiles:

| Método          | Qué hace                                   | Ejemplo                    | Resultado         |
| --------------- | ------------------------------------------ | -------------------------- | ----------------- |
| `lower()`       | Convierte a minúsculas                     | `'Ana'.lower()`            | `'ana'`           |
| `upper()`       | Convierte a mayúsculas                     | `'Ana'.upper()`            | `'ANA'`           |
| `strip()`       | Quita espacios de los extremos             | `' hola '.strip()`         | `'hola'`          |
| `replace(a, b)` | Sustituye apariciones de `a` por `b`       | `'hola'.replace('h', 'H')` | `'Hola'`          |
| `split(sep)`    | Divide la cadena usando un separador       | `'Ana,Luis'.split(',')`    | `['Ana', 'Luis']` |
| `join(partes)`  | Une textos usando la cadena como separador | `' y '.join(partes)`       | `'Ana y Luis'`    |

### Cambiar mayúsculas y minúsculas

```python
nombre = 'AnA García'

print(nombre.lower())
print(nombre.upper())
```

Salida:

```text
ana garcía
ANA GARCÍA
```

### Eliminar espacios de los extremos con `strip()`

Cuando recibes texto de una persona, es habitual que incluya espacios al principio o al final sin querer:

```python
titulo = '   Mi primera práctica   '
limpio = titulo.strip()

print(limpio)
```

Salida:

```text
Mi primera práctica
```

`strip()` elimina los espacios de los extremos, pero no los espacios que separan las palabras.

### Sustituir texto con `replace()`

`replace(a, b)` devuelve una cadena en la que las apariciones de `a` se sustituyen por `b`:

```python
frase = 'Me gusta estudiar Java'
nueva_frase = frase.replace('Java', 'Python')

print(nueva_frase)
```

Salida:

```text
Me gusta estudiar Python
```

La cadena original sigue siendo la misma.

### Dividir texto con `split()`

El método `split()` divide una cadena y devuelve una **lista** con sus partes. Las listas son una colección ordenada de valores que estudiaremos en una unidad posterior.

```python
datos = 'Ana,Luis,Marta'
partes = datos.split(',')

print(partes)
```

Salida:

```text
['Ana', 'Luis', 'Marta']
```

Hemos indicado la coma como separador. Si utilizas `split()` sin argumento, Python divide el texto por los espacios en blanco:

```python
frase = 'Python es muy útil'
partes = frase.split()

print(partes)
```

Salida:

```text
['Python', 'es', 'muy', 'útil']
```

### Unir partes con `join()`

El método `join()` hace el recorrido contrario: une varios textos utilizando como separador la cadena sobre la que se llama.

```python
partes = ['Ana', 'Luis', 'Marta']

resultado = ' y '.join(partes)
print(resultado)
```

Salida:

```text
Ana y Luis y Marta
```

Fíjate en la posición del separador: se escribe antes del punto. Es `' y '.join(partes)`, no `partes.join(' y ')`.

También podemos combinar `split()` y `join()`:

```python
datos = 'Ana,Luis,Marta'
partes = datos.split(',')

print(' / '.join(partes))
```

Salida:

```text
Ana / Luis / Marta
```

### ¡Importante! Los métodos no cambian la cadena original

Este ejemplo puede resultar sorprendente:

```python
titulo = '  hola  '
titulo.strip()

print(titulo)
```

La salida conserva los espacios:

```text
  hola
```

¿Por qué? Porque `strip()` devuelve una cadena nueva, pero no la hemos guardado. Para conservar el resultado, debes asignarlo:

```python
titulo = '  hola  '
titulo = titulo.strip()

print(titulo)
```

Salida:

```text
hola
```

Esta regla se aplica también a `lower()`, `upper()`, `replace()` y los demás métodos que producen una cadena nueva.

## 7. f-strings y formato de números

Ya utilizaste f-strings en la lección de entrada y salida. Ahora vamos a profundizar un poco más.

Una **f-string** es una cadena precedida por la letra `f`. Permite insertar variables y expresiones entre llaves:

```python
nombre = 'Ana'
cantidad = 3

print(f'{nombre} tiene {cantidad} tareas')
```

Salida:

```text
Ana tiene 3 tareas
```

Dentro de las llaves también puedes incluir expresiones sencillas:

```python
cantidad = 3
print(f'Mañana tendrá {cantidad + 1} tareas')
```

Salida:

```text
Mañana tendrá 4 tareas
```

### Controlar los decimales

Cuando muestras números decimales, quizá quieras decidir cuántas cifras aparecen después del punto. Para eso puedes utilizar una especificación de formato dentro de la f-string.

La forma `:.2f` indica que el número se mostrará con dos decimales:

```python
total = 12.5
print(f'Total: {total:.2f}')
```

Salida:

```text
Total: 12.50
```

Con `:.1f` se muestra un decimal:

```python
nota = 8.567
print(f'Nota: {nota:.1f}')
```

Salida:

```text
Nota: 8.6
```

Python redondea el valor mostrado según el formato. El formato no convierte la variable original en texto de forma permanente ni cambia el valor almacenado: controla cómo se presenta.

Esto resuelve una molestia de la lección anterior: con `print('Total:', 12.5)` no puedes controlar los decimales, y con concatenación haría falta convertir. La f-string convierte y formatea en un paso. En este curso las utilizaremos como forma habitual de construir mensajes.

## 8. Ejemplo guiado: limpiar el título de una lección

Vamos a aplicar varios conceptos a un problema realista.

**Problema:** tenemos un título con espacios sobrantes y mayúsculas inconsistentes. Queremos limpiarlo y mostrar una vista previa.

**Dato inicial:**

```python
titulo = '  introduccion a PYTHON  '
```

**Estrategia:**

1. Eliminar los espacios de los extremos.
2. Convertir el texto a minúsculas.
3. Sustituir la palabra `python` por `Python`.
4. Mostrar el texto limpio, su longitud y sus diez primeros caracteres.

**Solución:**

```python
titulo = '  introduccion a PYTHON  '
limpio = titulo.strip().lower().replace('python', 'Python')

print('Título original:', repr(titulo))
print('Título limpio:', limpio)
print('Longitud:', len(limpio))
print(f'Vista previa: {limpio[:10]}...')
```

Salida esperada:

```text
Título original: '  introduccion a PYTHON  '
Título limpio: introduccion a Python
Longitud: 21
Vista previa: introducci...
```

**Vamos a leer el código paso a paso:**

- `strip()` elimina los espacios del principio y del final.
- `lower()` convierte el contenido a minúsculas.
- `replace('python', 'Python')` cambia la palabra después de haberla normalizado.
- Los métodos se pueden encadenar porque cada uno devuelve una cadena nueva.
- `repr(titulo)` muestra una representación del texto en la que se aprecian las comillas y los espacios sobrantes.
- `len(limpio)` cuenta los caracteres del título limpio.
- `limpio[:10]` extrae los diez primeros caracteres.

**Prueba a modificarlo:** cambia `.lower()` por `.upper()`. Antes de ejecutar, intenta predecir qué ocurrirá con `replace('python', 'Python')`. ¿Encontrará la palabra que intenta sustituir?

## 9. Laboratorio práctico: explorar una cadena

**Objetivo:** practicar índices, slices, métodos y la inmutabilidad.

**Archivo:** crea un archivo llamado `cadenas.py` en tu carpeta de proyecto.

### Paso 1. Crear y limpiar una frase

Escribe:

```python
frase = '  Python es claro  '
limpia = frase.strip()

print(frase)
print(limpia)
print(len(limpia))
```

Guarda el archivo y ejecútalo. Comprueba que `frase` conserva los espacios y que `limpia` ya no los tiene.

### Paso 2. Consultar caracteres y extraer un fragmento

Añade:

```python
print(limpia[0], limpia[-1])
print(limpia[0:6])
```

Deberías obtener la primera y la última letra, y después la palabra `Python`.

### Paso 3. Probar métodos

Añade:

```python
print(limpia.lower(), limpia.upper())
```

Observa cómo cambia la presentación del texto.

### Paso 4. Dividir y volver a unir

Añade:

```python
partes = limpia.split()
print(partes)
print(' | '.join(partes))
```

La última línea debe mostrar:

```text
Python | es | claro
```

### Paso 5. Formatear un número

Añade:

```python
nota = 8.5
print(f'Nota: {nota:.1f}')
```

### Paso 6. Comprobar la inmutabilidad

Prueba a añadir esta línea:

```python
limpia[0] = 'p'
```

Guarda y ejecuta. Verás el `TypeError` que indica que no puedes asignar un carácter de una cadena.

Después elimina o comenta esa línea y crea una cadena nueva:

```python
modificada = 'p' + limpia[1:]
print(modificada)
```

**Resultado esperado del laboratorio:**

- La longitud de `limpia` es `15`.
- El primer carácter es `P` y el último es `o`.
- El slice `limpia[0:6]` muestra `Python`.
- La unión de las palabras muestra `Python | es | claro`.
- La nota aparece como `8.5`.

**Si algo no coincide, revisa estas pistas:**

- Si `frase` aparece sin espacios, quizá hayas reasignado `frase` en lugar de guardar el resultado en `limpia`.
- Si `split()` devuelve una sola parte, comprueba que la frase contiene espacios entre las palabras.
- Si el error de inmutabilidad señala otra línea, revisa si has intentado asignar un valor a otro índice de una cadena.

## 10. Errores frecuentes y depuración

| Síntoma                                                    | Causa probable                                                                          | Cómo corregirlo                                                      |
| ---------------------------------------------------------- | --------------------------------------------------------------------------------------- | -------------------------------------------------------------------- |
| `TypeError: 'str' object does not support item assignment` | Se intentó cambiar un carácter mediante su índice.                                      | Crea una cadena nueva con concatenación, slicing o `replace()`.      |
| `IndexError: string index out of range`                    | Se intentó acceder a una posición que no existe.                                        | Comprueba `len()` y recuerda que los índices empiezan en cero.       |
| `TypeError: can only concatenate str (not "int") to str`   | Se concatenó texto con un número.                                                       | Convierte con `str()` o utiliza una f-string.                        |
| `strip()` parece no hacer nada.                            | No se guardó la cadena que devuelve el método.                                          | Asigna el resultado: `texto = texto.strip()`.                        |
| La f-string muestra las llaves literalmente.               | Falta la letra `f` delante de las comillas.                                             | Escribe `f'Hola, {nombre}'`.                                         |
| `join()` produce un error.                                 | Se llamó sobre la lista en vez de sobre el separador, o hay elementos que no son texto. | Usa `' - '.join(partes)` y asegúrate de que las partes sean cadenas. |

Cuando un método parece no tener efecto, hazte esta pregunta: **¿he guardado el resultado que devuelve?** Recuerda que las cadenas originales no se modifican.

## 11. Buenas prácticas y criterio profesional

- **Regla del lenguaje:** las cadenas son inmutables; los índices empiezan en cero; `split()` devuelve una lista y los métodos producen cadenas nuevas.
- **Convención aceptada:** limpia el texto que recibes con `strip()` y usa `f'...'` para construir mensajes.
- **Preferencia de estilo:** no encadenes demasiadas operaciones si dificulta la lectura; si la cadena de métodos se vuelve larga, guarda resultados intermedios en variables con nombres claros.
- **Decisión de contexto:** elige el formato adecuado (`:.2f` para importes y `:.1f` para notas; para cantidades enteras normalmente no necesitas decimales) y comprueba que una cadena no esté vacía antes de acceder a `texto[0]`.
- **Recuerda la inmutabilidad:** si un método parece no hacer nada, pregúntate si guardaste el resultado.

Un único estilo de composición de mensajes —en este curso, las f-strings— evita mezclar concatenaciones, comas y formatos distintos en el mismo archivo.

## 12. Ejercicios

Intenta resolver cada ejercicio antes de desplegar la solución. Si te atascas, vuelve a la sección correspondiente y prueba los ejemplos en tu editor.

### Ejercicio 1. Nivel 1 — Comprensión

Con `palabra = 'Python'`, predice el resultado de estas expresiones:

1. `palabra[1]`
2. `palabra[-2]`
3. `palabra[:4]`
4. `len(palabra)`

**Criterios de aceptación:** cuatro resultados correctos y una frase que explique por qué `[-2]` no es la segunda letra.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

1. `palabra[1]` → `'y'`.
2. `palabra[-2]` → `'o'`.
3. `palabra[:4]` → `'Pyth'`.
4. `len(palabra)` → `6`.

#### Por qué funciona

Los índices positivos empiezan en `0`; los negativos cuentan desde el final: `[-1]` es la última letra y `[-2]`, la penúltima. En el slice `[:4]`, el índice `4` queda excluido.

#### Conceptos utilizados

- Índices positivos y negativos.
- Slices y `len()`.

#### Errores habituales

- Confundir `[-2]` con la segunda letra: para eso es `[1]`.
- Pensar que el límite final de un slice se incluye.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea un archivo `limpieza.py`. Define `texto = ' HOLA Python '`, elimina los espacios de los extremos, convierte el texto a minúsculas, cambia `python` por `Python` y muestra el resultado con una f-string que incluya su longitud.

**Criterio de aceptación:** la salida debe ser `Resultado: hola Python (11 caracteres)`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
texto = ' HOLA Python '
limpio = texto.strip().lower().replace('python', 'Python')

print(f'Resultado: {limpio} ({len(limpio)} caracteres)')
```

Salida esperada:

```text
Resultado: hola Python (11 caracteres)
```

#### Por qué funciona

Cada método devuelve una cadena nueva, por eso podemos encadenarlos. La f-string inserta el texto limpio y el resultado de `len(limpio)`.

#### Conceptos utilizados

- `strip()`, `lower()` y `replace()`.
- Métodos encadenados.
- f-strings.

#### Errores habituales

- Olvidar alguno de los métodos.
- Intentar sustituir `Python` después de convertirlo a minúsculas con una búsqueda que ya no coincide.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Explica por qué falla este código y ofrece una versión que funcione:

```python
nombre = 'ana'
nombre[0] = 'A'
print(nombre)
```

**Criterios de aceptación:** debes identificar el `TypeError`, explicar la inmutabilidad y conseguir que la salida final sea `Ana`.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

El error es:

```text
TypeError: 'str' object does not support item assignment
```

Las cadenas son inmutables: no se puede asignar un carácter a una posición. Una versión correcta:

```python
nombre = 'ana'
nombre = 'A' + nombre[1:]
print(nombre)
```

Salida esperada:

```text
Ana
```

#### Por qué funciona

`nombre[1:]` obtiene el resto de la cadena a partir del segundo carácter. Al concatenar `'A'` con ese trozo se crea una cadena nueva, que se guarda en la variable.

#### Conceptos utilizados

- Inmutabilidad de las cadenas.
- Slices y concatenación.

#### Errores habituales

- Utilizar `upper()` sobre toda la cadena: produciría `ANA`, no `Ana`.
- Usar `replace('a', 'A')`: cambiaría todas las `a`, no solo la primera.

</details>

### Reto opcional — Dividir y unir

Con `datos = 'Ana,Luis,Marta'`, consigue la salida `Ana / Luis / Marta` usando `split()` y `join()` en dos líneas.

**Criterio de aceptación:** la salida debe ser exacta y no debe incluir corchetes.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
datos = 'Ana,Luis,Marta'
partes = datos.split(',')

print(' / '.join(partes))
```

Salida esperada:

```text
Ana / Luis / Marta
```

#### Por qué funciona

`split(',')` produce las tres partes y `join()` las une usando el separador indicado. El separador de `join()` se escribe antes del punto, sobre la cadena que actúa como pegamento.

#### Conceptos utilizados

- `split()` y `join()`.
- Listas como resultado intermedio (se estudiarán más adelante).

#### Errores habituales

- Escribir `partes.join(' / ')`: el separador se escribe antes del punto, no después.
- Imprimir `partes` directamente: mostraría `['Ana', 'Luis', 'Marta']`.

</details>

## 13. Integración con el proyecto longitudinal

Todavía no corresponde abrir el gestor de tareas. Cuando se abra, los títulos podrán llegar con espacios accidentales y habrá que normalizarlos con `strip()`; las etiquetas de estado usarán `lower()` y las fichas y resúmenes se compondrán con f-strings. Esta lección deja preparadas las herramientas para trabajar con texto de forma más fiable.

## 14. Resumen

Ideas clave:

- Una cadena es una secuencia de caracteres y su tipo en Python es `str`.
- Puedes delimitarla con comillas simples o dobles y utilizar secuencias de escape como `\n` y `\t`.
- El operador `+` concatena cadenas y `*` las repite.
- Los índices empiezan en cero; los negativos cuentan desde el final.
- `len()` devuelve la longitud y `[inicio:fin]` extrae un fragmento sin incluir el límite final.
- Las cadenas son inmutables: no puedes cambiar un carácter directamente.
- `strip()`, `lower()`, `upper()`, `replace()`, `split()` y `join()` permiten realizar operaciones habituales.
- Los métodos devuelven cadenas nuevas; debes guardar el resultado si quieres conservarlo.
- Las f-strings insertan valores y permiten controlar la presentación de números con formatos como `:.2f` o `:.1f`.

Comprueba que ya puedes:

- Extraer un carácter con un índice y una parte de una cadena con un slice.
- Explicar por qué no puedes escribir `texto[0] = 'A'`.
- Limpiar y normalizar texto utilizando métodos.
- Dividir una cadena con `split()` y unir partes con `join()`.
- Crear un mensaje con una f-string y mostrar dos decimales.

## 15. Mini-proyecto: ficha de usuario

Vamos a combinar lo aprendido con algo de las lecciones anteriores.

**Objetivo:** crear un programa que solicite el nombre, el apellido y el correo electrónico de una persona. Después limpiará los datos y mostrará una pequeña ficha.

El programa debe:

1. Pedir nombre, apellido y correo con `input()`.
2. Eliminar los espacios sobrantes de cada dato.
3. Convertir el correo a minúsculas.
4. Obtener las iniciales en mayúsculas.
5. Mostrar el nombre completo y una nota con un decimal.

**Archivo:** `ficha.py`.

**Criterios de aceptación:** con `ana`, `garcia` y `ANA@EJEMPLO.COM`, las iniciales son `AG`, el correo `ana@ejemplo.com` y la nota aparece como `8.5`. El programa no intenta modificar una cadena por índice.

> **Advertencia:** este ejemplo supone que el nombre y el apellido no están vacíos. Más adelante aprenderemos a validar entradas para evitar errores cuando una persona no escriba algún dato.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
nombre = input('Nombre: ').strip()
apellido = input('Apellido: ').strip()
correo = input('Correo: ').strip().lower()

iniciales = (nombre[0] + apellido[0]).upper()
nota = 8.5

print('Iniciales:', iniciales)
print('Correo:', correo)
print(f'{nombre} {apellido} — nota: {nota:.1f}')
```

Diálogo de consola:

```text
Nombre:  ana
Apellido:  garcia
Correo:  ANA@EJEMPLO.COM
Iniciales: AG
Correo: ana@ejemplo.com
ana garcia — nota: 8.5
```

#### Por qué funciona

`input()` recibe cada dato como una cadena. `strip()` se aplica al resultado de `input()` antes de guardarlo, así que las iniciales no salen con espacios. `lower()` normaliza el correo a minúsculas. Los índices `[0]` obtienen la primera letra de cada nombre y `upper()` las convierte en mayúsculas. La f-string presenta el nombre completo y `:.1f` muestra la nota con un decimal.

#### Conceptos utilizados

- `input()` y limpieza de texto.
- `strip()`, `lower()` y `upper()`.
- Índices y concatenación.
- f-strings y formato de números.

#### Errores habituales

- Pedir el dato y aplicar `strip()` en un `print()` en lugar de al guardarlo.
- Escribir `nombre[0].upper() + apellido[0].upper()` y guardar las iniciales ya formateadas: también funciona, pero conviene elegir un solo estilo.
- Usar `:.2f` cuando el enunciado pide un decimal.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `ficha.py` con los datos del ejemplo y comprueba las tres líneas de salida.
2. Explica por qué aplicamos `strip()` al recibir cada dato y no solamente al imprimirlo.
3. Explica por qué las iniciales se obtienen con índices y no intentando modificar los caracteres.
4. Comprueba que el correo aparece en minúsculas y que la nota tiene un decimal.
5. Compara tus respuestas con las soluciones ocultas.

Criterios de revisión: uso correcto de índices y métodos, comprensión de la inmutabilidad, normalización del texto y formato de la f-string.

**Estado:** lección «Cadenas de texto», pendiente de autoevaluación. Siguiente lección: «Valores verdaderos y falsos».

## Recursos

- [Text Sequence Type — str](https://docs.python.org/3/library/stdtypes.html#text-sequence-type-str): referencia oficial de cadenas, índices y métodos.
- [Formatted string literals — Python Language Reference](https://docs.python.org/3/reference/lexical_analysis.html#f-strings): sintaxis oficial de las f-strings, incluido el formato de números.

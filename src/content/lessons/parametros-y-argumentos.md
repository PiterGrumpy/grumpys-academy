---
title: 'Parámetros y argumentos'
description: 'Argumentos posicionales y nombrados, valores por defecto, orden y el problema de los valores por defecto mutables.'
course: python
unit: 'Funciones y diseño modular'
order: 25
---

# Parámetros y argumentos

## Posicionales: el orden importa

En la lección anterior llamaste a las funciones pasando los argumentos en el mismo orden en el que aparecen los parámetros:

```python
def mostrar_compra(producto, cantidad):
    return f'{cantidad} x {producto}'


print(mostrar_compra('cuaderno', 3))
print(mostrar_compra(3, 'cuaderno'))
```

Salida esperada:

```text
3 x cuaderno
cuaderno x 3
```

Estos se llaman **argumentos posicionales**: Python asigna cada valor al parámetro que ocupa su misma posición. El primer argumento va al primer parámetro, el segundo al segundo y así sucesivamente. Por eso `mostrar_compra(3, 'cuaderno')` no da error, pero produce un resultado sin sentido.

Los argumentos posicionales son cómodos cuando la llamada se lee sola, como `mostrar_compra('cuaderno', 3)`. Cuando hay varios parámetros parecidos o valores que podrían confundirse, conviene escribir el nombre del parámetro en la llamada.

## Argumentos nombrados

Un **argumento nombrado** indica explícitamente a qué parámetro corresponde un valor. Se escribe con el nombre del parámetro, un signo igual y el valor:

```python
def mostrar_compra(producto, cantidad):
    return f'{cantidad} x {producto}'


print(mostrar_compra(producto='cuaderno', cantidad=3))
print(mostrar_compra(cantidad=3, producto='cuaderno'))
```

Salida esperada:

```text
3 x cuaderno
3 x cuaderno
```

Con argumentos nombrados el orden ya no importa, porque cada valor viaja con la etiqueta de su parámetro. Además, la llamada se entiende sin mirar la definición: quien lee `mostrar_compra(cantidad=3, producto='cuaderno')` sabe qué significa cada número.

Se pueden mezclar argumentos posicionales y nombrados, siempre que los posicionales vayan primero:

```python
def mostrar_compra(producto, cantidad):
    return f'{cantidad} x {producto}'


print(mostrar_compra('cuaderno', cantidad=3))
```

Salida esperada:

```text
3 x cuaderno
```

En cambio, esta llamada falla porque coloca un argumento posicional después de uno nombrado:

```python
mostrar_compra(producto='cuaderno', 3)
```

El error de sintaxis termina así:

```text
SyntaxError: positional argument follows keyword argument
```

Y esta otra falla porque el parámetro `producto` recibe dos valores:

```python
mostrar_compra('cuaderno', producto='regla', cantidad=3)
```

El error termina así:

```text
TypeError: mostrar_compra() got multiple values for argument 'producto'
```

Si se escribe mal el nombre de un parámetro, Python lo detecta en lugar de ignorarlo:

```python
mostrar_compra(producto='cuaderno', precio=3)
```

El error termina así:

```text
TypeError: mostrar_compra() got an unexpected keyword argument 'precio'
```

> **Regla:** primero los argumentos posicionales, después los nombrados. Un parámetro solo puede recibir un valor en cada llamada, y los nombres deben coincidir exactamente con los de la definición.

## Valores por defecto

Muchas funciones tienen parámetros que casi siempre reciben el mismo valor. Para esos casos se define un **valor por defecto**: el valor que toma el parámetro si la llamada no lo indica.

```python
def saludar(nombre, saludo='Hola'):
    return f'{saludo}, {nombre}!'


print(saludar('Ana'))
print(saludar('Luis', 'Buenas'))
print(saludar('Marta', saludo='Bienvenida'))
```

Salida esperada:

```text
Hola, Ana!
Buenas, Luis!
Bienvenida, Marta!
```

- En `saludar('Ana')`, el parámetro `saludo` no recibe argumento y usa `'Hola'`.
- En `saludar('Luis', 'Buenas')`, el segundo argumento posicional sustituye al valor por defecto.
- En `saludar('Marta', saludo='Bienvenida')`, el argumento nombrado también lo sustituye.

Los parámetros con valor por defecto son opcionales en la llamada; los que no lo tienen son obligatorios. Por eso los parámetros con valor por defecto deben escribirse **después** de los obligatorios. Si se colocan antes, Python ni siquiera puede leer la definición:

```python
def saludar(saludo='Hola', nombre):
    return f'{saludo}, {nombre}!'
```

El error termina así:

```text
SyntaxError: parameter without a default follows parameter with a default
```

La regla es: primero los parámetros obligatorios, luego los que tienen valor por defecto. Una función puede tener varios valores por defecto:

```python
def formatear_precio(valor, moneda='€', decimales=2):
    return f'{valor:.{decimales}f} {moneda}'


print(formatear_precio(18))
print(formatear_precio(18.5, decimales=1))
print(formatear_precio(20, moneda='$', decimales=0))
```

Salida esperada:

```text
18.00 €
18.5 €
20 $
```

La expresión `{valor:.{decimales}f}` usa el número guardado en `decimales` como parte del formato: con `2` muestra dos decimales, con `1` muestra uno y con `0` ninguno. Es una f-string con formato dinámico; el resto del comportamiento ya lo conoces.

> **Consejo:** los valores por defecto también son parte de la documentación de la función. Elige valores razonables y habituales para quien la llama, no aleatorios.

## El problema de los valores por defecto mutables

Los valores por defecto se evalúan **una sola vez**, cuando Python lee la definición de la función, no cada vez que se llama. Esto es inofensivo con números, textos o booleanos, pero se convierte en un problema cuando el valor por defecto es una lista o un diccionario, porque ambos pueden modificarse.

Mira este ejemplo:

```python
def agregar_etiqueta(etiqueta, etiquetas=[]):
    etiquetas.append(etiqueta)
    return etiquetas


print(agregar_etiqueta('casa'))
print(agregar_etiqueta('estudio'))
print(agregar_etiqueta('python'))
```

Salida esperada:

```text
['casa']
['casa', 'estudio']
['casa', 'estudio', 'python']
```

Lo que parece una función independiente en realidad reutiliza **la misma lista** en todas las llamadas que no indican `etiquetas`. La lista se creó una sola vez al definir la función y cada llamada añadió un elemento a esa lista compartida. Si el programa se ejecuta durante horas, las etiquetas de una tarea acaban mezcladas con las de otra.

El mismo problema ocurre con un diccionario:

```python
def crear_tarea(titulo, datos={}):
    datos['titulo'] = titulo
    return datos


primera = crear_tarea('Comprar leche')
segunda = crear_tarea('Estudiar Python')
print(primera)
print(segunda)
```

Salida esperada:

```text
{'titulo': 'Estudiar Python'}
{'titulo': 'Estudiar Python'}
```

Ambas variables apuntan al mismo diccionario: la segunda llamada sobrescribió el título de la primera.

La solución recomendada es usar `None` como valor por defecto y crear la lista o el diccionario dentro de la función:

```python
def agregar_etiqueta(etiqueta, etiquetas=None):
    if etiquetas is None:
        etiquetas = []
    etiquetas.append(etiqueta)
    return etiquetas


print(agregar_etiqueta('casa'))
print(agregar_etiqueta('estudio'))
```

Salida esperada:

```text
['casa']
['estudio']
```

Aquí `None` significa «no me han pasado ninguna lista». En cada llamada que no recibe `etiquetas`, la función crea una lista nueva. Si quien llama sí pasa una lista, la función utiliza esa:

```python
def agregar_etiqueta(etiqueta, etiquetas=None):
    if etiquetas is None:
        etiquetas = []
    etiquetas.append(etiqueta)
    return etiquetas


mis_etiquetas = ['casa']
resultado = agregar_etiqueta('estudio', mis_etiquetas)
print(resultado)
print(mis_etiquetas)
```

Salida esperada:

```text
['casa', 'estudio']
['casa', 'estudio']
```

En este caso la función modifica la lista que recibió, porque así está escrita: `etiquetas.append(...)` cambia el objeto original. No es un valor por defecto lo que ocurre aquí, sino un efecto sobre el argumento. Cuando quieras evitar modificar la lista de quien llama, trabaja sobre una copia:

```python
def agregar_etiqueta(etiqueta, etiquetas=None):
    if etiquetas is None:
        etiquetas = []
    else:
        etiquetas = etiquetas.copy()
    etiquetas.append(etiqueta)
    return etiquetas


mis_etiquetas = ['casa']
resultado = agregar_etiqueta('estudio', mis_etiquetas)
print(resultado)
print(mis_etiquetas)
```

Salida esperada:

```text
['casa', 'estudio']
['casa']
```

Ahora la función devuelve una lista nueva y la original queda intacta. Decidir si una función modifica su argumento o devuelve uno nuevo es una decisión de diseño que conviene dejar clara en su nombre y en su docstring.

> **Advertencia:** nunca uses `[]`, `{}` ni `set()` como valores por defecto si la función puede modificarlos. Usa `None` y crea el valor dentro del cuerpo. Los números, las cadenas, las tuplas y los booleanos son inmutables y no tienen este problema.

## Ejemplo guiado

**Problema:** una tienda necesita generar las líneas de un pedido. Cada línea debe mostrar el producto, la cantidad, el precio total con descuento y el importe formateado. Algunos pedidos llevan descuento y otros no; la moneda puede cambiar y algunos productos se piden de uno en uno.

**Datos de entrada:** tres pedidos de ejemplo con distinto número de argumentos.

**Estrategia:** separar el cálculo del formato. Una función calcula el importe aplicando cantidad y descuento; otra da formato al precio con moneda y decimales configurables. La línea del pedido llama a las dos.

```python
def calcular_importe(precio_unitario, cantidad=1, descuento=0):
    base = precio_unitario * cantidad
    return base - base * descuento / 100


def formatear_precio(valor, moneda='€', decimales=2):
    return f'{valor:.{decimales}f} {moneda}'


def linea_pedido(producto, precio_unitario, cantidad=1, descuento=0):
    total = calcular_importe(precio_unitario, cantidad, descuento)
    return f'{producto} x {cantidad}: {formatear_precio(total)}'


print(linea_pedido('Cuaderno', 4.5, 3))
print(linea_pedido('Bolígrafo', 1.2, cantidad=10, descuento=10))
print(linea_pedido(precio_unitario=25, producto='Mochila', descuento=5))
```

Salida esperada:

```text
Cuaderno x 3: 13.50 €
Bolígrafo x 10: 10.80 €
Mochila x 1: 23.75 €
```

**Lectura paso a paso:**

- `calcular_importe` tiene un parámetro obligatorio (`precio_unitario`) y dos opcionales (`cantidad` y `descuento`). Multiplica el precio por la cantidad y resta el porcentaje de descuento.
- `formatear_precio` convierte un número en texto con los decimales y la moneda indicados. Tiene dos valores por defecto y puede recibir el número en la primera posición.
- `linea_pedido` recibe el producto y su precio; la cantidad y el descuento son opcionales. Llama a `calcular_importe` pasando los argumentos en orden y a `formatear_precio` con sus valores por defecto.
- En la segunda llamada se usan argumentos nombrados para dejar claro que `10` es la cantidad y `10` es el porcentaje de descuento.
- En la tercera llamada se combinan argumentos nombrados en otro orden; el resultado sigue siendo correcto porque todos están etiquetados.

**Modificación propuesta:** cambia la llamada de `Mochila` para que use moneda `'$'` y muestre un solo decimal: `linea_pedido(precio_unitario=25, producto='Mochila', descuento=5)` no permite cambiar la moneda porque `linea_pedido` no tiene ese parámetro. Añade `moneda='€'` y `decimales=2` a `linea_pedido` y pásalos a `formatear_precio`; comprueba que la línea de la mochila se muestra como `Mochila x 1: 23.8 $` si usas un decimal y moneda dólar.

## Laboratorio práctico

**Objetivo:** comprobar en la consola cómo un valor por defecto mutable se comparte entre llamadas y cómo corregirlo con `None`.

**Archivo:** `parametros.py` en tu carpeta `python-curso`.

**Pasos:**

1. Crea el archivo con la versión con el error:

   ```python
   def registrar_etiqueta(etiqueta, etiquetas=[]):
       etiquetas.append(etiqueta)
       return etiquetas


   print(registrar_etiqueta('casa'))
   print(registrar_etiqueta('estudio'))
   print(registrar_etiqueta('python'))
   ```

2. Ejecuta el archivo y observa que las tres llamadas comparten la misma lista:

   ```text
   ['casa']
   ['casa', 'estudio']
   ['casa', 'estudio', 'python']
   ```

3. Cambia la función para usar `etiquetas=None` y crear una lista nueva cuando no se reciba ninguna. Añade también una llamada con una lista propia:

   ```python
   def registrar_etiqueta(etiqueta, etiquetas=None):
       if etiquetas is None:
           etiquetas = []
       etiquetas.append(etiqueta)
       return etiquetas


   print(registrar_etiqueta('casa'))
   print(registrar_etiqueta('estudio'))
   propias = ['trabajo']
   print(registrar_etiqueta('python', propias))
   print(propias)
   ```

   Salida esperada:

   ```text
   ['casa']
   ['estudio']
   ['trabajo', 'python']
   ['trabajo', 'python']
   ```

4. Añade a la función un parámetro `mayusculas=False` y devuelve las etiquetas en mayúsculas cuando sea `True`; prueba a llamarla con `registrar_etiqueta('casa', mayusculas=True)` y comprueba que el resultado es `['CASA']`.

5. Prueba a llamar a la función con un nombre de parámetro que no existe, por ejemplo `registrar_etiqueta('casa', lista=[])`, y lee el mensaje de error.

**Resultado esperado:** las listas de las llamadas sin argumento son independientes, la lista pasada como argumento sí se modifica si no se copia y los argumentos nombrados permiten omitir los parámetros intermedios.

**Errores previsibles y pistas:**

- Si `['casa']` aparece en la segunda llamada, la función sigue usando `etiquetas=[]` en la definición: sustitúyelo por `etiquetas=None` y crea la lista dentro.
- Si `propias` se modifica y no querías que ocurriera, haz `etiquetas = etiquetas.copy()` antes de `append`.
- Si aparece `TypeError: registrar_etiqueta() got an unexpected keyword argument 'lista'`, revisa el nombre del parámetro en la definición: es `etiquetas`.

## Errores frecuentes y depuración

| Síntoma                                                                     | Causa probable                                                     | Cómo localizarlo y corregirlo                                                    |
| --------------------------------------------------------------------------- | ------------------------------------------------------------------ | -------------------------------------------------------------------------------- |
| `SyntaxError: positional argument follows keyword argument`                 | Se escribió un argumento posicional después de uno nombrado        | Coloca todos los posicionales delante y los nombrados al final                   |
| `SyntaxError: parameter without a default follows parameter with a default` | Un parámetro obligatorio está después de uno con valor por defecto | Ordena la firma: primero los obligatorios y luego los opcionales                 |
| `TypeError: ... got an unexpected keyword argument '...'`                   | El nombre del argumento nombrado no coincide con ningún parámetro  | Compara el nombre escrito en la llamada con el de `def`                          |
| `TypeError: ... got multiple values for argument '...'`                     | Un parámetro recibe valor posicional y nombrado a la vez           | Deja un solo valor por parámetro en cada llamada                                 |
| `TypeError: ... missing 1 required positional argument: '...'`              | Falta un argumento obligatorio                                     | Revisa qué parámetros no tienen valor por defecto y pásalos                      |
| La misma lista o diccionario aparece modificada en llamadas distintas       | Valor por defecto mutable (`[]` o `{}`) evaluado una sola vez      | Usa `None` como valor por defecto y crea la estructura dentro de la función      |
| Una lista o un diccionario del llamador cambia sin esperarlo                | La función modifica el argumento mutable recibido                  | Documenta el efecto o trabaja con `.copy()` antes de modificarlo                 |
| Un valor por defecto parece no actualizarse                                 | Se asumió que el valor por defecto se recalcula en cada llamada    | Recuerda que se evalúa al definir; si depende de datos, conviértelo en parámetro |

> **Advertencia:** un valor por defecto se evalúa una vez, no en cada llamada. Si el valor por defecto es una expresión con una lista, un diccionario o un conjunto, la misma estructura se reutiliza en todas las llamadas.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** los argumentos posicionales se asignan por orden; los nombrados por nombre; los posicionales deben ir antes que los nombrados; los parámetros con valor por defecto van después de los obligatorios.
- **Convención aceptada:** usa argumentos nombrados cuando haya varios parámetros del mismo tipo o cuando el significado de un valor no sea evidente en la llamada, por ejemplo `precio_final(100, descuento=10, iva=21)`. Usa posicionales para lo obvio, como `formatear_precio(18)`.
- **Preferencia de estilo:** no conviertas todos los parámetros en opcionales. Un parámetro obligatorio expresa que la función no puede trabajar sin ese dato; un valor por defecto debe responder a un caso frecuente y razonable.
- **Decisión de contexto:** si una función recibe una lista o un diccionario y los modifica, el nombre y la documentación deben avisarlo (`agregar_etiqueta`, `registrar_venta`). Si no es necesario modificarlos, trabaja con una copia o devuelve una estructura nueva; así quien llama conserva el control de sus datos.

En un proyecto junior, una firma clara y pocos parámetros bien nombrados evitan muchos errores. Si una función empieza a acumular parámetros opcionales para hacer de todo, probablemente conviene dividirla en funciones más pequeñas o agrupar datos relacionados en un diccionario, algo que practicarás en las lecciones siguientes.

> **Consejo:** antes de añadir un valor por defecto, pregúntate si el valor por defecto es inmutable. Si es una lista, un diccionario o un conjunto, usa `None` y créalo dentro de la función.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice la salida exacta de este programa y explica por qué la última llamada no da error aunque `True` no sea un dominio:

```python
def crear_correo(usuario, dominio='ejemplo.com', mayusculas=False):
    correo = f'{usuario}@{dominio}'
    if mayusculas:
        return correo.upper()
    return correo


print(crear_correo('ana'))
print(crear_correo('luis', 'escuela.org'))
print(crear_correo(usuario='marta', mayusculas=True))
print(crear_correo('pepe', dominio='correo.net', mayusculas=False))
print(crear_correo('ana', True))
```

Después escribe la llamada correcta para obtener `ANA@EJEMPLO.COM` usando solo el nombre de usuario y el parámetro `mayusculas`.

**Criterios de aceptación:** cinco líneas de salida en el orden correcto, una explicación del papel de la posición en la última llamada y una llamada con `mayusculas=True` que produzca `ANA@EJEMPLO.COM`.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

Salida esperada:

```text
ana@ejemplo.com
luis@escuela.org
MARTA@EJEMPLO.COM
pepe@correo.net
ana@True
```

La última llamada no da error porque `True` ocupa la segunda posición, que corresponde al parámetro `dominio`, no a `mayusculas`. El dominio se convierte en el texto `'True'` al interpolarlo en la f-string y `mayusculas` conserva su valor `False`.

La llamada correcta para obtener `ANA@EJEMPLO.COM` es:

```python
print(crear_correo('ana', mayusculas=True))
```

#### Por qué funciona

En las tres primeras llamadas se usan valores por defecto y argumentos nombrados. En `crear_correo(usuario='marta', mayusculas=True)`, `dominio` no se indica y toma `'ejemplo.com'`; `mayusculas` se indica por nombre y se salta el parámetro intermedio. En la última llamada, `True` se asigna por posición a `dominio` porque los argumentos posicionales siempre se colocan en el orden de la definición.

#### Conceptos utilizados

- Argumentos posicionales y argumentos nombrados.
- Valores por defecto.
- Mezcla de argumentos posicionales y nombrados.
- F-strings y método `upper()`.

#### Errores habituales

- Pensar que `True` activa `mayusculas` por su significado: la posición decide, no el valor.
- Escribir `crear_correo('ana', mayusculas=True, dominio='escuela.org')` y creer que falla por el orden: los nombrados pueden ir en cualquier orden.
- Olvidar que el valor por defecto de `dominio` es `'ejemplo.com'` y esperar otra cosa en `'ana@True'`.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea `precios.py` con dos funciones:

1. `precio_final(precio, descuento=0, iva=21)`: aplica primero el descuento porcentual al precio y después añade el IVA porcentual. Devuelve el importe final sin redondear.
2. `formatear_precio(valor, moneda='€')`: devuelve el importe con dos decimales y la moneda indicada, por ejemplo `108.90 €`.

Prueba estas llamadas e imprime sus resultados:

```python
print(formatear_precio(precio_final(100)))
print(formatear_precio(precio_final(100, descuento=10)))
print(formatear_precio(precio_final(100, descuento=10, iva=10)))
print(formatear_precio(precio_final(iva=10, precio=50, descuento=20), moneda='$'))
```

**Pista:** calcula primero `base = precio - precio * descuento / 100` y después aplica el IVA sobre `base`.

**Criterios de aceptación:** las salidas son `121.00 €`, `108.90 €`, `99.00 €` y `44.00 $`; las funciones devuelven valores sin imprimir; los argumentos pueden pasarse por posición o por nombre según convenga.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
def precio_final(precio, descuento=0, iva=21):
    base = precio - precio * descuento / 100
    return base + base * iva / 100


def formatear_precio(valor, moneda='€'):
    return f'{valor:.2f} {moneda}'


print(formatear_precio(precio_final(100)))
print(formatear_precio(precio_final(100, descuento=10)))
print(formatear_precio(precio_final(100, descuento=10, iva=10)))
print(formatear_precio(precio_final(iva=10, precio=50, descuento=20), moneda='$'))
```

Salida esperada:

```text
121.00 €
108.90 €
99.00 €
44.00 $
```

#### Por qué funciona

`precio_final` calcula el descuento sobre el precio original y suma el IVA sobre la base ya rebajada. Sus valores por defecto permiten llamarla con un solo argumento (`descuento=0`, `iva=21`). En la última llamada los tres argumentos son nombrados y aparecen en otro orden; Python los asigna por nombre. `formatear_precio` recibe el importe y, opcionalmente, la moneda, y devuelve el texto formateado con `:.2f`.

#### Conceptos utilizados

- Parámetros con valores por defecto.
- Argumentos nombrados y posicionales.
- Funciones que llaman a otras funciones.
- Formato de números con `:.2f`.

#### Errores habituales

- Aplicar el IVA antes del descuento: el resultado cambia porque el porcentaje se calcula sobre una base distinta.
- Imprimir dentro de `precio_final` o `formatear_precio` y devolver `None`.
- Pasar `moneda='$'` en una llamada con un argumento posicional detrás: recuerda que los posicionales van primero.
- Formatear con `round()` en lugar de con la f-string y perder los ceros decimales.

</details>

### Ejercicio 3. Nivel 2 — Transferencia

Este programa tiene un error que solo se ve al crear varias tareas:

```python
def crear_tarea(titulo, etiquetas=[]):
    return {'titulo': titulo, 'etiquetas': etiquetas}


tarea_a = crear_tarea('Comprar pan')
tarea_a['etiquetas'].append('casa')
tarea_b = crear_tarea('Estudiar Python')
print(tarea_a)
print(tarea_b)
```

1. Predice su salida y explica el problema.
2. Corrige `crear_tarea` para que cada tarea tenga su propia lista por defecto y, si se le pasa una lista, guarde una copia en lugar de compartir la original.
3. Prueba el resultado con este código:

```python
tarea_a = crear_tarea('Comprar pan')
tarea_a['etiquetas'].append('casa')
tarea_b = crear_tarea('Estudiar Python')
etiquetas = ['estudio']
tarea_c = crear_tarea('Repasar', etiquetas)
etiquetas.append('python')
print(tarea_a)
print(tarea_b)
print(tarea_c)
```

**Pista:** usa `None` como valor por defecto y `etiquetas.copy()` cuando sí recibas una lista.

**Criterios de aceptación:** `tarea_b` tiene la lista vacía, `tarea_a` conserva `['casa']`, `tarea_c` contiene solo `['estudio']` y la lista original `etiquetas` termina como `['estudio', 'python']` sin afectar a `tarea_c`.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

La versión inicial muestra las dos tareas con `['casa']`, porque ambas comparten la lista creada en la definición de la función.

Versión corregida:

```python
def crear_tarea(titulo, etiquetas=None):
    if etiquetas is None:
        etiquetas = []
    else:
        etiquetas = etiquetas.copy()
    return {'titulo': titulo, 'etiquetas': etiquetas}


tarea_a = crear_tarea('Comprar pan')
tarea_a['etiquetas'].append('casa')
tarea_b = crear_tarea('Estudiar Python')
etiquetas = ['estudio']
tarea_c = crear_tarea('Repasar', etiquetas)
etiquetas.append('python')
print(tarea_a)
print(tarea_b)
print(tarea_c)
```

Salida esperada:

```text
{'titulo': 'Comprar pan', 'etiquetas': ['casa']}
{'titulo': 'Estudiar Python', 'etiquetas': []}
{'titulo': 'Repasar', 'etiquetas': ['estudio']}
```

#### Por qué funciona

Con `etiquetas=None`, cada llamada sin lista crea una lista nueva dentro de la función, así que `tarea_a` y `tarea_b` no comparten nada. Cuando se pasa la lista `etiquetas`, `.copy()` devuelve una lista nueva con los mismos elementos; modificarla después no cambia la lista guardada dentro de `tarea_c`. La lista original del llamador queda libre para seguir su curso.

#### Conceptos utilizados

- El problema de los valores por defecto mutables.
- `None` como centinela para indicar «sin valor».
- Copia superficial de una lista con `.copy()`.
- Diccionarios y listas dentro de una función.

#### Errores habituales

- Cambiar `etiquetas=[]` por `etiquetas=None` y olvidar crear la lista dentro del `if`: la función falla con `AttributeError` al hacer `append` sobre `None`.
- Asignar `etiquetas = etiquetas or []`: si la lista recibida está vacía, se sustituye por una nueva y se pierde la referencia que esperaba el llamador; además confunde el caso «vacía» con «no pasada».
- Copiar solo con `etiquetas[:]` y no entender que para esta estructura plana es suficiente; en estructuras anidadas haría falta otra estrategia.

</details>

### Ejercicio 4. Nivel 3 — Resolución

Crea `factura.py` con dos funciones:

1. `calcular_total(precios, descuento=0, iva=21)`: recibe una lista de precios, suma los importes, aplica el descuento porcentual sobre la suma y añade el IVA porcentual. Devuelve el total sin redondear.
2. `resumen_factura(cliente, precios, descuento=0, iva=21, moneda='€')`: devuelve un texto como `Ana: 2 artículos, total 36.30 €`. Si hay un solo artículo, escribe `1 artículo`; si no hay ninguno, `0 artículos`. No debe modificar la lista `precios`.

Prueba al menos estos casos e imprime cada resultado:

```python
print(resumen_factura('Ana', [20, 10]))
print(resumen_factura('Luis', [20, 10], descuento=10))
print(resumen_factura('Marta', [100], iva=10, moneda='$'))
print(resumen_factura('Sin compras', []))
```

**Pista:** usa un bucle para sumar los precios; no necesitas modificar la lista. Para el singular y el plural puedes guardar la palabra en una variable con un `if`.

**Criterios de aceptación:** las salidas son `Ana: 2 artículos, total 36.30 €`, `Luis: 2 artículos, total 32.67 €`, `Marta: 1 artículo, total 110.00 $` y `Sin compras: 0 artículos, total 0.00 €`. La lista original no cambia y las funciones no imprimen.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```python
def calcular_total(precios, descuento=0, iva=21):
    subtotal = 0
    for precio in precios:
        subtotal = subtotal + precio
    base = subtotal - subtotal * descuento / 100
    return base + base * iva / 100


def resumen_factura(cliente, precios, descuento=0, iva=21, moneda='€'):
    total = calcular_total(precios, descuento, iva)
    cantidad = len(precios)
    articulo = 'artículo' if cantidad == 1 else 'artículos'
    return f'{cliente}: {cantidad} {articulo}, total {total:.2f} {moneda}'


print(resumen_factura('Ana', [20, 10]))
print(resumen_factura('Luis', [20, 10], descuento=10))
print(resumen_factura('Marta', [100], iva=10, moneda='$'))
print(resumen_factura('Sin compras', []))
```

Salida esperada:

```text
Ana: 2 artículos, total 36.30 €
Luis: 2 artículos, total 32.67 €
Marta: 1 artículo, total 110.00 $
Sin compras: 0 artículos, total 0.00 €
```

#### Por qué funciona

`calcular_total` recorre la lista y acumula los precios sin modificarla. Después aplica descuento e IVA sobre el subtotal y devuelve el resultado. `resumen_factura` delega el cálculo en `calcular_total`, cuenta los elementos con `len(precios)`, elige la palabra correcta según la cantidad y aplica el formato con dos decimales. La lista vacía produce un subtotal de `0`, que se formatea como `0.00`.

#### Conceptos utilizados

- Parámetros con valores por defecto.
- Argumentos posicionales y nombrados.
- Funciones que llaman a otras funciones.
- Recorrido de listas con acumulador.
- Expresión condicional y formateo con f-strings.

#### Errores habituales

- Ordenar o modificar `precios` dentro de `calcular_total` y alterar los datos de quien llama.
- Escribir `len(precios)` dentro de la f-string sin guardar antes la palabra; es más legible calcularla aparte.
- Poner `iva=21` antes de `descuento=0` en la definición: no es un problema por sí solo, pero cambia el orden de los argumentos posicionales y puede confundir llamadas como `resumen_factura('Ana', [20, 10], 10)`, donde `10` sería el descuento solo si ese parámetro va primero tras la lista.
- Redondear en `calcular_total` en lugar de al presentar el texto; el total debe conservar su precisión.

</details>

### Reto opcional

Crea `equipos.py` con estas funciones:

1. `crear_equipo(nombre, miembros=None)`: devuelve un diccionario con `'nombre'` y `'miembros'`. Si no se pasan miembros, crea una lista vacía; si se pasan, guarda una copia.
2. `inscribir(equipo, nombre)`: añade un miembro a la lista del equipo si el nombre no está vacío y devuelve `True`; si el nombre está vacío, no lo añade y devuelve `False`.

Prueba lo siguiente e imprime los equipos y la lista original:

```python
base = ['Ana']
equipo_a = crear_equipo('Ajedrez', base)
equipo_b = crear_equipo('Robótica')
inscribir(equipo_a, 'Luis')
inscribir(equipo_b, 'Marta')
inscribir(equipo_b, '')
base.append('Pepe')
print(equipo_a)
print(equipo_b)
print(base)
```

**Pista:** en `crear_equipo` diferencia `miembros is None` de una lista vacía pasada a propósito. En `inscribir`, comprueba el nombre antes de añadirlo.

**Criterios de aceptación:** las salidas son `{'nombre': 'Ajedrez', 'miembros': ['Ana', 'Luis']}`, `{'nombre': 'Robótica', 'miembros': ['Marta']}` y `['Ana', 'Pepe']`; los dos equipos no comparten listas con `base` ni entre sí; inscribir una cadena vacía no añade nada.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
def crear_equipo(nombre, miembros=None):
    if miembros is None:
        miembros = []
    else:
        miembros = miembros.copy()
    return {'nombre': nombre, 'miembros': miembros}


def inscribir(equipo, nombre):
    nombre = nombre.strip()
    if nombre == '':
        return False
    equipo['miembros'].append(nombre)
    return True


base = ['Ana']
equipo_a = crear_equipo('Ajedrez', base)
equipo_b = crear_equipo('Robótica')
print(inscribir(equipo_a, 'Luis'))
print(inscribir(equipo_b, 'Marta'))
print(inscribir(equipo_b, ''))
base.append('Pepe')
print(equipo_a)
print(equipo_b)
print(base)
```

Salida esperada:

```text
True
True
False
{'nombre': 'Ajedrez', 'miembros': ['Ana', 'Luis']}
{'nombre': 'Robótica', 'miembros': ['Marta']}
['Ana', 'Pepe']
```

#### Por qué funciona

`crear_equipo` crea una lista nueva cuando no recibe miembros y una copia cuando sí los recibe, por lo que las tres listas (`base`, la de `equipo_a` y la de `equipo_b`) son independientes. `inscribir` modifica el diccionario de un equipo concreto y devuelve un booleano que indica si la operación se realizó. Los equipos son diccionarios con una lista dentro; el empaquetado sigue siendo el mismo que ya usabas en las colecciones.

#### Conceptos utilizados

- Parámetros opcionales con `None` para valores mutables.
- Copia de listas con `.copy()`.
- Diccionarios con listas anidadas.
- Funciones que devuelven booleanos.

#### Errores habituales

- Usar `miembros=[]` en la definición: ambos equipos vacíos compartirían la misma lista y `Marta` aparecería en los dos.
- Comprobar `if not miembros` en lugar de `if miembros is None`: una lista vacía pasada a propósito debería copiarse y seguir siendo independiente; con `not` se sustituye por otra lista nueva, lo que no siempre es deseable.
- No hacer `.strip()` al nombre y aceptar un nombre formado solo por espacios.
- Hacer `equipo['miembros'] = equipo['miembros'] + [nombre]` en lugar de `append`: es válido, pero crea otra lista y puede sorprender si otra variable apuntaba a la lista anterior.

</details>

## Integración con el proyecto longitudinal

El gestor de tareas se beneficia directamente de los argumentos con nombre y los valores por defecto. Actualiza las tres funciones que ya tenías al principio de `gestor.py`:

```python
def texto_etiquetas(etiquetas, separador=', ', texto_vacio='sin etiquetas'):
    if len(etiquetas) == 0:
        return texto_vacio
    return separador.join(sorted(etiquetas))


def formatear_tarea(tarea, mostrar_id=True):
    estado = 'hecha' if tarea['hecha'] else 'pendiente'
    prefijo = f"{tarea['id']}. " if mostrar_id else ''
    return f"{prefijo}{tarea['titulo']} - {estado} [{texto_etiquetas(tarea['etiquetas'])}]"


def buscar_por_texto(tareas, texto, ignorar_mayusculas=True):
    if ignorar_mayusculas:
        buscado = texto.strip().lower()
        return [tarea for tarea in tareas if buscado in tarea['titulo'].lower()]
    buscado = texto.strip()
    return [tarea for tarea in tareas if buscado in tarea['titulo']]
```

- `texto_etiquetas` permite cambiar el separador o el texto de las tareas sin etiquetas sin tocar la función.
- `formatear_tarea` puede ocultar el `id` cuando se quiere una lista más limpia.
- `buscar_por_texto` puede distinguir mayúsculas si se le pide con `ignorar_mayusculas=False`.

En el menú, las llamadas existentes siguen funcionando sin cambios porque los nuevos parámetros tienen valores por defecto. Puedes probar variantes con un fragmento como este:

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
]

print(formatear_tarea(tareas[0]))
print(formatear_tarea(tareas[1], mostrar_id=False))
print(texto_etiquetas(set(), separador=' | ', texto_vacio='ninguna'))
print([tarea['titulo'] for tarea in buscar_por_texto(tareas, 'PYTHON')])
print([tarea['titulo'] for tarea in buscar_por_texto(tareas, 'python', ignorar_mayusculas=False)])
```

Salida esperada:

```text
1. Comprar leche - pendiente [casa]
Estudiar Python - hecha [estudio, python]
ninguna
['Estudiar Python']
[]
```

Observa que `buscar_por_texto(tareas, 'PYTHON')` encuentra la tarea porque ignora mayúsculas por defecto, mientras que con `ignorar_mayusculas=False` busca el texto exacto `python` en un título que contiene `Python` y no lo encuentra. El comportamiento del menú no cambia; acabas de ganar configuración sin duplicar funciones.

## Resumen

Ideas clave:

- Los argumentos posicionales se asignan por orden; los nombrados se asignan por el nombre del parámetro y pueden ir en cualquier orden.
- Los argumentos posicionales deben escribirse antes de los nombrados, y cada parámetro recibe un solo valor por llamada.
- Los valores por defecto hacen opcionales algunos parámetros y se escriben después de los obligatorios.
- Los valores por defecto se evalúan una sola vez, al definir la función.
- Nunca uses listas, diccionarios o conjuntos como valores por defecto mutables: usa `None` y crea la estructura dentro de la función.
- Modificar un argumento mutable afecta a quien lo pasó; si no es lo deseado, trabaja con `.copy()` o devuelve una estructura nueva.

Comprueba que puedes:

- Llamar a una función usando argumentos posicionales y nombrados, y predecir qué parámetro recibe cada valor.
- Definir una función con valores por defecto en el orden correcto.
- Explicar con un ejemplo por qué `etiquetas=[]` es peligroso y cómo corregirlo con `None`.
- Decidir si una función debe modificar una lista recibida o devolver una copia.

## Mini-proyecto: presupuesto de un taller

Un taller mecánico prepara presupuestos de servicios. Cada servicio tiene un nombre, un precio base y una lista de materiales. Crea `taller.py` con estas funciones, que deben devolver su resultado y no imprimir nada:

1. `crear_servicio(nombre, precio, materiales=None)`: devuelve un diccionario con las claves `'nombre'`, `'precio'` y `'materiales'`. Si no se pasan materiales, usa una lista vacía; si se pasan, guarda una copia.
2. `agregar_material(servicio, material)`: elimina los espacios de los extremos del material; si queda vacío, devuelve `False`; si no, lo añade a los materiales del servicio y devuelve `True`.
3. `formatear_importe(valor, moneda='€')`: devuelve el importe con dos decimales y la moneda indicada.
4. `calcular_importe(servicio, descuento=0, iva=21)`: aplica el descuento porcentual al precio base del servicio y después añade el IVA porcentual. Devuelve el total sin redondear.
5. `resumen_servicio(servicio, descuento=0, iva=21, moneda='€')`: devuelve un texto como `Cambio de aceite [Filtro, Aceite 5W30]: 96.80 €` o `Revisión de frenos [sin materiales]: 163.35 $`. Si no hay materiales, muestra `sin materiales`; si los hay, los une con `, ` en el orden en que se añadieron.

Después ejecuta este bloque e imprime las salidas:

```python
aceite = crear_servicio('Cambio de aceite', 80)
agregar_material(aceite, 'Filtro')
agregar_material(aceite, 'Aceite 5W30')
frenos = crear_servicio(precio=150, nombre='Revisión de frenos')
compartidos = ['Pastillas']
pastillas = crear_servicio('Cambio de pastillas', 60, compartidos)
compartidos.append('Líquido')
print(resumen_servicio(aceite))
print(resumen_servicio(frenos, descuento=10, moneda='$'))
print(resumen_servicio(pastillas, iva=10))
print(compartidos)
```

**Criterios de aceptación:**

- La salida es exactamente:

  ```text
  Cambio de aceite [Filtro, Aceite 5W30]: 96.80 €
  Revisión de frenos [sin materiales]: 163.35 $
  Cambio de pastillas [Pastillas]: 66.00 €
  ['Pastillas', 'Líquido']
  ```

- Dos servicios sin materiales no comparten la misma lista y añadir materiales a uno no afecta al otro.
- `compartidos` conserva `'Líquido'` y el servicio `pastillas` no lo incluye, gracias a la copia.
- Las funciones devuelven su valor; solo el bloque final usa `print`.
- `resumen_servicio` acepta argumentos posicionales y nombrados y combina los valores por defecto de descuento, IVA y moneda.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
def crear_servicio(nombre, precio, materiales=None):
    if materiales is None:
        materiales = []
    else:
        materiales = materiales.copy()
    return {'nombre': nombre, 'precio': precio, 'materiales': materiales}


def agregar_material(servicio, material):
    material = material.strip()
    if material == '':
        return False
    servicio['materiales'].append(material)
    return True


def formatear_importe(valor, moneda='€'):
    return f'{valor:.2f} {moneda}'


def calcular_importe(servicio, descuento=0, iva=21):
    base = servicio['precio'] - servicio['precio'] * descuento / 100
    return base + base * iva / 100


def resumen_servicio(servicio, descuento=0, iva=21, moneda='€'):
    total = calcular_importe(servicio, descuento=descuento, iva=iva)
    if len(servicio['materiales']) == 0:
        materiales = 'sin materiales'
    else:
        materiales = ', '.join(servicio['materiales'])
    return f"{servicio['nombre']} [{materiales}]: {formatear_importe(total, moneda)}"


aceite = crear_servicio('Cambio de aceite', 80)
agregar_material(aceite, 'Filtro')
agregar_material(aceite, 'Aceite 5W30')
frenos = crear_servicio(precio=150, nombre='Revisión de frenos')
compartidos = ['Pastillas']
pastillas = crear_servicio('Cambio de pastillas', 60, compartidos)
compartidos.append('Líquido')
print(resumen_servicio(aceite))
print(resumen_servicio(frenos, descuento=10, moneda='$'))
print(resumen_servicio(pastillas, iva=10))
print(compartidos)
```

Salida esperada:

```text
Cambio de aceite [Filtro, Aceite 5W30]: 96.80 €
Revisión de frenos [sin materiales]: 163.35 $
Cambio de pastillas [Pastillas]: 66.00 €
['Pastillas', 'Líquido']
```

#### Por qué funciona

`crear_servicio` evita compartir la lista por defecto usando `None` y copia la lista recibida con `.copy()`. `agregar_material` modifica únicamente la lista del servicio indicado y devuelve un booleano. `calcular_importe` separa el cálculo del formato y aplica descuento e IVA en el orden pedido. `resumen_servicio` delega el cálculo en `calcular_importe`, formatea el total con `formatear_importe` y construye la lista de materiales con `join()`. Las llamadas nombradas de `frenos` demuestran que el orden no importa cuando los argumentos están etiquetados.

#### Conceptos utilizados

- Valores por defecto inmutables y `None` como centinela.
- Copia de listas con `.copy()`.
- Argumentos posicionales y nombrados.
- Funciones que llaman a otras funciones.
- Diccionarios, listas y `join()`.
- Formateo de números con `:.2f`.

#### Errores habituales

- Escribir `materiales=[]` en `crear_servicio` y compartir la lista entre todos los servicios.
- No hacer `.strip()` en `agregar_material` y aceptar cadenas de espacios.
- Aplicar el descuento después del IVA o calcular el IVA solo sobre el precio base sin descontar: el importe final cambia.
- Imprimir dentro de `resumen_servicio` y devolver `None`, con lo que el `print` exterior mostraría `None`.
- Olvidar pasar `descuento` e `iva` a `calcular_importe` dentro de `resumen_servicio` y usar siempre los valores por defecto.
- Hacer `materiales = servicio['materiales']` y modificar accidentalmente la estructura del servicio: en este caso el texto solo se lee, pero conviene no confundir lectura con modificación.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `taller.py` y las versiones finales de los ejercicios; comprueba que cada salida coincide con la esperada.
2. Explica con tus palabras la diferencia entre un argumento posicional y uno nombrado, y por qué `etiquetas=[]` es peligroso.
3. Compara tu solución del mini-proyecto con la oculta y anota si algún servicio compartió materiales o si te costó decidir cuándo copiar una lista.

Criterios de revisión: firmas con valores por defecto en el orden correcto, llamadas con argumentos nombrados bien escritas, ausencia de valores por defecto mutables, funciones que no imprimen y salidas idénticas a las esperadas.

**Estado:** lección «Parámetros y argumentos», pendiente de autoevaluación. Unidad «Funciones y diseño modular» avanzando; siguiente lección: «Alcance».

## Recursos

- [Default Argument Values](https://docs.python.org/3/tutorial/controlflow.html#default-argument-values): explicación oficial de los valores por defecto y del problema de los valores mutables.
- [Keyword Arguments](https://docs.python.org/3/tutorial/controlflow.html#keyword-arguments): cómo funcionan los argumentos nombrados en las llamadas.
- [More on Defining Functions](https://docs.python.org/3/tutorial/controlflow.html#more-on-defining-functions): resumen de las formas de definir parámetros en Python 3.
- [Data model — function objects](https://docs.python.org/3/reference/datamodel.html#functions): referencia sobre los objetos función y sus atributos, incluido el comportamiento de los valores por defecto.
- [PEP 8 — Programming Recommendations](https://peps.python.org/pep-0008/#programming-recommendations): recomendaciones de estilo sobre comparaciones con `None` y valores por defecto.

---
title: 'Descomposición'
description: 'Dividir un problema en funciones pequeñas con una responsabilidad, diseñar contratos antes de codificar y refactorizar sin cambiar el comportamiento.'
course: python
unit: 'Funciones y diseño modular'
order: 27
---

# Descomposición

## Una función, una responsabilidad

Hasta ahora has escrito funciones que calculan un importe, formatean un texto o validan un dato. Cuando un programa crece, aparece la tentación de concentrar toda la lógica en una función que lo hace todo: calcular, mostrar, modificar datos y devolver un resultado. Esa función es difícil de leer, de probar y de reutilizar.

Mira este ejemplo:

```python
def procesar(datos):
    total = 0
    for x in datos:
        total = total + x
    media = total / len(datos)
    mayor = datos[0]
    for x in datos:
        if x > mayor:
            mayor = x
    datos.sort()
    print(f'Media: {media:.2f}')
    print(f'Mayor: {mayor}')
    return media
```

`procesar` y `datos` no dicen nada sobre el problema. Además, la función:

- Calcula la media.
- Busca el mayor valor.
- Modifica la lista recibida al ordenarla.
- Imprime los resultados.
- Devuelve solo la media.
- Falla con `ZeroDivisionError` si la lista está vacía y con `IndexError` al acceder a `datos[0]`.

Cada una de esas tareas es una **responsabilidad** distinta. El principio de **responsabilidad única** aplicado a funciones dice que una función debería tener una sola razón para cambiar: si cambia la forma de calcular la media, no debería verse afectado el formato del informe; si cambia el informe, no debería cambiar el cálculo de la media.

Descomponer consiste en dividir un problema en partes más pequeñas que se puedan nombrar, entender y probar por separado. Cada parte se convierte en una función con un nombre expresivo y una tarea clara. La función que coordina las llama en el orden adecuado.

## Nombres expresivos y funciones pequeñas

Un buen nombre de función responde a la pregunta «¿qué hace?» sin necesidad de leer el cuerpo. Normalmente empieza por un verbo en infinitivo y describe el resultado o la acción:

| Nombre poco claro | Nombre expresivo    | Por qué mejora                       |
| ----------------- | ------------------- | ------------------------------------ |
| `procesar`        | `calcular_informe`  | Dice qué produce y con qué finalidad |
| `datos`           | `ventas_del_mes`    | Explica qué contiene la variable     |
| `hacer`           | `aplicar_descuento` | Describe la operación concreta       |
| `aux`             | `formatear_euros`   | Indica que da formato a un importe   |
| `comprobar`       | `es_edad_valida`    | Expresa que devuelve un booleano     |

Una función pequeña es más fácil de nombrar y de probar. No hay un límite exacto de líneas, pero una buena señal es que se pueda leer de un vistazo y resumir en una frase sin usar «y». Si para describirla necesitas encadenar varias acciones («calcula el total, le aplica el descuento, imprime el recibo y guarda el resultado»), probablemente hay varias funciones dentro.

Esto no significa que toda línea deba ser una función. Extraer una función tiene sentido cuando:

- La operación tiene un nombre propio que aclara el código.
- Se repite en varios sitios.
- Es un cálculo complejo que conviene probar por separado.
- Aísla una decisión que puede cambiar en el futuro.

Crear funciones diminutas para una suma trivial puede dificultar la lectura sin aportar nada. La descomposición busca claridad, no cantidad de funciones.

## Diseñar antes de codificar: el contrato de una función

Antes de escribir una función conviene decidir qué promete. Ese acuerdo entre quien llama y la función se llama **contrato** y tiene varias partes:

- **Nombre:** describe la tarea.
- **Entradas:** qué parámetros recibe, qué tipo de dato o estructura espera y qué requisitos deben cumplir.
- **Salida:** qué devuelve y qué significa el valor devuelto.
- **Efectos secundarios:** si imprime, si modifica la lista o el diccionario recibido o si no toca nada.
- **Invariantes:** propiedades que deben cumplirse siempre, por ejemplo que un total nunca sea negativo o que una lista de identificadores no tenga duplicados.
- **Casos límite:** situaciones que suelen romper el código, como una lista vacía, un valor cero, un número negativo, un texto vacío o un elemento duplicado.

Por ejemplo, el contrato de una función `calcular_total(precios, descuento=0)` podría ser:

| Parte               | Acuerdo                                                                                |
| ------------------- | -------------------------------------------------------------------------------------- |
| Entradas            | `precios`: lista de números no negativos; `descuento`: número entre 0 y 100            |
| Salida              | Número con el total después de aplicar el descuento                                    |
| Efectos secundarios | Ninguno: no imprime ni modifica la lista recibida                                      |
| Invariante          | El total devuelto nunca es negativo                                                    |
| Casos límite        | Lista vacía devuelve `0`; descuento `0` devuelve la suma; descuento `100` devuelve `0` |

El contrato no tiene que escribirse en un archivo aparte; puede quedar en un comentario, en el docstring de la función o simplemente claro en tu cabeza antes de empezar. Lo importante es que quien llama sepa qué esperar y que la función cumpla lo prometido. Si la función recibe datos que no cumplen los requisitos, puede devolver un valor especial acordado (por ejemplo `None`) o más adelante lanzar un error controlado; lo que no debe hacer es fallar de forma imprevisible.

Distinguir estos conceptos ayuda a razonar:

- Una **precondición** es lo que se espera antes de llamar: por ejemplo, que la lista contenga números.
- Una **postcondición** es lo que se garantiza al volver: por ejemplo, que el resultado es un número no negativo.
- Un **invariante** es una propiedad que se conserva antes y después; por ejemplo, que la función no cambia la longitud de la lista.

El contrato también sirve para decidir los límites de una función: si una tarea no forma parte de su promesa, debe ir en otra función. Así se evita que una función empiece a hacer «un poco más» y termine asumiendo todo el programa.

## Refactorizar sin cambiar el comportamiento

**Refactorizar** es reorganizar código para mejorar su estructura sin cambiar lo que hace. Es una operación delicada: si a la vez cambias el diseño y el comportamiento, un fallo puede venir de cualquiera de los dos cambios.

Un proceso seguro es:

1. Guarda una o varias entradas con su salida actual para comparar después.
2. Identifica las responsabilidades mezcladas.
3. Extrae una función con un nombre claro sin alterar el resultado.
4. Ejecuta y compara la salida con la versión anterior.
5. Repite con la siguiente responsabilidad.
6. Prueba también casos límite: lista vacía, un solo elemento, valores en el límite.

En los primeros pasos puedes comprobar las entradas y salidas copiando el código en la consola o en un archivo nuevo. Más adelante el curso tratará pruebas automatizadas; por ahora basta con tener ejemplos concretos que se puedan repetir.

## Ejemplo guiado

**Problema:** una tienda quiere generar un informe de ventas. Cada venta tiene un producto, un precio unitario y una cantidad. Si el subtotal llega a `50 €`, se aplica un `10 %` de descuento al total. El informe debe mostrar una línea por venta y los totales, y debe funcionar también si no hay ventas. No se debe modificar la lista de ventas.

**Datos de entrada:**

```python
ventas = [
    {'producto': 'Cuaderno', 'precio': 4.5, 'cantidad': 2},
    {'producto': 'Mochila', 'precio': 40, 'cantidad': 1},
    {'producto': 'Bolígrafo', 'precio': 1.2, 'cantidad': 5},
]
```

**Estrategia:** separar el cálculo de cada venta, el subtotal, el descuento y el formato. Una última función compone el informe completo sin imprimir; el programa principal lo muestra.

**Contratos de las funciones:**

| Función            | Entradas             | Salida                        | Efectos |
| ------------------ | -------------------- | ----------------------------- | ------- |
| `importe_venta`    | diccionario de venta | importe de esa venta          | ninguno |
| `subtotal_ventas`  | lista de ventas      | suma de los importes          | ninguno |
| `descuento_ventas` | subtotal numérico    | importe del descuento         | ninguno |
| `total_ventas`     | lista de ventas      | subtotal menos descuento      | ninguno |
| `formatear_euros`  | número               | texto con dos decimales y `€` | ninguno |
| `generar_informe`  | lista de ventas      | texto del informe completo    | ninguno |

```python
def importe_venta(venta):
    return venta['precio'] * venta['cantidad']


def subtotal_ventas(ventas):
    subtotal = 0
    for venta in ventas:
        subtotal = subtotal + importe_venta(venta)
    return subtotal


def descuento_ventas(subtotal):
    if subtotal >= 50:
        return subtotal * 0.10
    return 0


def total_ventas(ventas):
    subtotal = subtotal_ventas(ventas)
    return subtotal - descuento_ventas(subtotal)


def formatear_euros(valor):
    return f'{valor:.2f} €'


def generar_informe(ventas):
    lineas = []
    for venta in ventas:
        importe = importe_venta(venta)
        lineas.append(f"{venta['producto']}: {formatear_euros(importe)}")
    subtotal = subtotal_ventas(ventas)
    descuento = descuento_ventas(subtotal)
    total = total_ventas(ventas)
    lineas.append(f'Subtotal: {formatear_euros(subtotal)}')
    lineas.append(f'Descuento: {formatear_euros(descuento)}')
    lineas.append(f'Total: {formatear_euros(total)}')
    return '\n'.join(lineas)


ventas = [
    {'producto': 'Cuaderno', 'precio': 4.5, 'cantidad': 2},
    {'producto': 'Mochila', 'precio': 40, 'cantidad': 1},
    {'producto': 'Bolígrafo', 'precio': 1.2, 'cantidad': 5},
]
print(generar_informe(ventas))
```

Salida esperada:

```text
Cuaderno: 9.00 €
Mochila: 40.00 €
Bolígrafo: 6.00 €
Subtotal: 55.00 €
Descuento: 5.50 €
Total: 49.50 €
```

**Lectura paso a paso:**

- `importe_venta` extrae el cálculo de una venta concreta. No conoce listas ni descuentos; solo multiplica precio por cantidad.
- `subtotal_ventas` recorre la lista, delega cada importe en `importe_venta` y acumula en una variable local.
- `descuento_ventas` recibe el subtotal y decide si aplica el porcentaje. Si el subtotal cambia de umbral, solo se toca esta función.
- `total_ventas` coordina las dos anteriores y devuelve el resultado final.
- `formatear_euros` centraliza el formato monetario. Si mañana los importes llevan otro símbolo o más decimales, se cambia aquí.
- `generar_informe` compone las líneas en una lista y las une con `join()`. No imprime: devuelve el texto. El `print` del programa principal es quien lo muestra.

**Casos límite:** si `ventas` está vacía, el bucle de líneas no se ejecuta, `subtotal_ventas` devuelve `0`, `descuento_ventas` devuelve `0` y el informe muestra tres líneas con `0.00 €`. No hay división por cero ni acceso a `ventas[0]` sin comprobar. Además, la lista original no se ordena ni se modifica.

**Modificación propuesta:** añade una venta de `Regla` con precio `2` y cantidad `2` y comprueba que el subtotal pasa a `59.00 €`, el descuento a `5.90 €` y el total a `53.10 €`. Después cambia el umbral de descuento a `60` y observa que ya no se aplica.

## Laboratorio práctico

**Objetivo:** diseñar un pequeño módulo de análisis de texto separando las responsabilidades en funciones que devuelven valores y probar los casos límite antes de ampliar el código.

**Archivo:** `texto.py` en tu carpeta `python-curso`.

**Pasos:**

1. Antes de escribir código, completa en papel o en un comentario el contrato de cuatro funciones: `palabras(texto)`, `contar_palabras(texto)`, `palabras_unicas(texto)` y `resumen_texto(texto)`. Decide qué devuelve cada una con un texto vacío o formado solo por espacios.

2. Crea el archivo con las funciones y el bloque de prueba:

   ```python
   def palabras(texto):
       return texto.lower().split()


   def contar_palabras(texto):
       return len(palabras(texto))


   def palabras_unicas(texto):
       return sorted(set(palabras(texto)))


   def resumen_texto(texto):
       total = contar_palabras(texto)
       if total == 0:
           return 'Texto vacío: 0 palabras'
       unicas = ', '.join(palabras_unicas(texto))
       return f'{total} palabras; únicas: {unicas}'


   print(resumen_texto('Hola mundo hola Python'))
   print(resumen_texto('   '))
   ```

3. Ejecuta el archivo y comprueba la salida:

   ```text
   4 palabras; únicas: hola, mundo, python
   Texto vacío: 0 palabras
   ```

4. Añade una función `palabra_mas_larga(texto)` que devuelva la palabra más larga en minúsculas o `''` si el texto no tiene palabras. Pista: recorre la lista de `palabras(texto)` y guarda la más larga; no uses `max()` todavía, compárala con un `if`.

5. Añade una llamada `print(repr(palabra_mas_larga('Hola mundo hola Python')))` y comprueba que devuelve `'python'`. Después prueba `repr(palabra_mas_larga(''))` y comprueba que devuelve `''` sin lanzar `IndexError`.

**Resultado esperado:** las funciones se pueden llamar por separado, ninguna imprime (salvo el bloque final de prueba) y los casos vacíos están resueltos.

**Errores previsibles y pistas:**

- Si `resumen_texto('   ')` lanza un error, revisa que `contar_palabras` devuelva `0` y que la función salga antes de hacer `join` sobre una lista vacía.
- Si `palabra_mas_larga('')` devuelve `IndexError: list index out of range`, falta comprobar si la lista de palabras está vacía antes de acceder a `lista[0]`.
- Si `palabras_unicas` devuelve una lista desordenada o con duplicados, revisa que estás usando `set()` y `sorted()`.

## Errores frecuentes y depuración

| Síntoma                                                                | Causa probable                                                      | Cómo localizarlo y corregirlo                                                           |
| ---------------------------------------------------------------------- | ------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| Una función imprime, modifica datos y además devuelve un valor         | Mezcla de presentación, cálculo y efectos secundarios               | Decide una responsabilidad por función y deja el `print` en el código que coordina      |
| `ZeroDivisionError: division by zero` al calcular una media            | No se comprobó la lista vacía antes de dividir                      | Devuelve un valor acordado o trata el caso vacío antes de dividir                       |
| `IndexError: list index out of range` al buscar el mayor o el primero  | Se accede a `valores[0]` sin comprobar que la lista tenga elementos | Trata primero `len(valores) == 0` y devuelve el valor especial del contrato             |
| Una lista recibida cambia de orden sin querer                          | Se usó `lista.sort()` dentro de la función                          | Usa `sorted(lista)`, que devuelve una lista nueva, o documenta que la función ordena    |
| Una función devuelve `None` cuando se esperaba un número               | Falta `return` en algún camino de la función                        | Revisa todos los caminos, incluidos los `if`, y devuelve un valor en cada uno           |
| Hay que corregir lo mismo en tres sitios                               | Se copió la misma fórmula o formato en varias funciones             | Extrae la operación repetida a una función con nombre y llama a ella desde las demás    |
| Una función se llama `procesar`, `datos` o `aux` y nadie sabe qué hace | El nombre no expresa la responsabilidad                             | Renómbrala con un verbo y un objeto del dominio: `calcular_total`, `filtrar_activas`    |
| Muchas funciones diminutas para operaciones triviales                  | Se descompuso en exceso sin ganar claridad                          | Agrupa operaciones que forman una idea coherente y deja helpers solo cuando aporten     |
| El resultado cambia después de «ordenar» el código                     | Se refactorizó y se cambió el comportamiento al mismo tiempo        | Conserva una salida de referencia, extrae una función cada vez y compara tras cada paso |

> **Advertencia:** si una función recibe una lista y la modifica, quien llama puede sufrir efectos inesperados. Decide si la función modifica la entrada o devuelve una nueva estructura, y deja esa decisión escrita en el contrato.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** una función puede recibir datos, hacer cálculos, producir efectos y devolver un valor, pero todo lo que hace debe ser intencionado y comprensible. Los nombres de funciones y variables en `snake_case`; las constantes en mayúsculas.
- **Convención aceptada:** una función, una tarea; nombres con verbo; dos líneas en blanco entre funciones; docstring breve que explique qué hace, qué devuelve y qué efectos tiene cuando no son obvios.
- **Preferencia de estilo:** las funciones de cálculo devuelven un valor y no imprimen; las funciones de presentación reciben datos ya calculados y construyen texto; las que modifican una estructura lo dicen en su nombre (`agregar_etiqueta`, `eliminar_tarea`). Las funciones pequeñas suelen ser más fáciles de leer y probar, pero no hay que partir en trozos una operación que se entiende de un vistazo.
- **Decisión de contexto:** en un proyecto junior, un máximo orientativo de 15 o 20 líneas por función ayuda a detectar responsabilidades mezcladas, siempre que no se convierta en una regla rígida. Si una función necesita más líneas para una tarea clara y secuencial, se acepta; si necesita muchas variables y condicionales anidados, probablemente se puede descomponer.

En un proyecto real se valora que otra persona pueda leer una función y saber qué hace, qué recibe y qué devuelve sin recorrer todo el programa. La descomposición también reduce el miedo a modificar código: si cambias una función pequeña con un contrato claro, sabes qué parte del programa puede verse afectada.

> **Consejo:** antes de programar, escribe en una frase el contrato de cada función. Si la frase tiene varios «y» o no sabes qué devuelve, todavía no está lista para escribirse.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Observa esta función y responde:

```python
def procesar(datos):
    total = 0
    for x in datos:
        total = total + x
    media = total / len(datos)
    mayor = datos[0]
    for x in datos:
        if x > mayor:
            mayor = x
    datos.sort()
    print(f'Media: {media:.2f}')
    print(f'Mayor: {mayor}')
    return media
```

1. Enumera al menos cuatro responsabilidades distintas que mezcla la función.
2. Explica qué ocurre si se llama con `[]` y por qué.
3. Explica qué efecto tiene `datos.sort()` sobre la lista original.
4. Reescribe el código en `resumen.py` con las funciones `media(valores)`, `mayor(valores)` y `resumen(valores)`. `resumen` debe devolver `'Sin datos'` para una lista vacía y, si hay datos, un texto con el formato `Media: 6.33 | Mayor: 8` sin modificar la lista.

Prueba:

```python
print(resumen([5, 8, 6]))
print(resumen([]))
```

**Criterios de aceptación:** las salidas son `Media: 6.33 | Mayor: 8` y `Sin datos`; la lista original no se modifica; cada función tiene una sola responsabilidad y no imprime.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

Responsabilidades mezcladas: calcular la media, buscar el mayor, ordenar la lista recibida, imprimir los resultados y devolver solo la media. Con `[]` falla con `ZeroDivisionError` al dividir entre `len(datos) == 0` (y si se superara esa línea, fallaría con `IndexError` en `datos[0]`). `datos.sort()` ordena la lista original en su sitio, modificando los datos de quien llamó a la función.

Versión descompuesta:

```python
def media(valores):
    total = 0
    for valor in valores:
        total = total + valor
    return total / len(valores)


def mayor(valores):
    mayor_valor = valores[0]
    for valor in valores:
        if valor > mayor_valor:
            mayor_valor = valor
    return mayor_valor


def resumen(valores):
    if len(valores) == 0:
        return 'Sin datos'
    return f'Media: {media(valores):.2f} | Mayor: {mayor(valores)}'


print(resumen([5, 8, 6]))
print(resumen([]))
```

Salida esperada:

```text
Media: 6.33 | Mayor: 8
Sin datos
```

#### Por qué funciona

`resumen` comprueba primero si la lista está vacía y sale con un texto acordado antes de llamar a las otras funciones. Si hay datos, `media` recorre la lista y divide entre su longitud; `mayor` inicializa el máximo con el primer elemento y lo actualiza cuando encuentra uno mayor. Ninguna función ordena la lista ni imprime; `resumen` devuelve el texto y el programa principal lo muestra con `print`.

#### Conceptos utilizados

- Responsabilidad única y descomposición.
- Contrato y caso límite de lista vacía.
- Funciones que llaman a otras funciones.
- Recorrido de listas con acumulador y comparación.

#### Errores habituales

- Llamar a `media(valores)` o `mayor(valores)` antes de comprobar la lista vacía: `resumen([])` lanzaría `ZeroDivisionError` o `IndexError`.
- Ordenar `valores` dentro de una función auxiliar y modificar los datos del llamador.
- Imprimir dentro de `resumen` y devolver `None`.
- Inicializar `mayor_valor = 0` y obtener resultados incorrectos con listas de números negativos.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea `entradas.py` para calcular el precio de una entrada a un museo. Antes de programar, escribe el contrato de cada función (entradas, salida, efectos y casos límite) en un comentario.

Reglas:

- Una edad válida es un número entero comprendido entre `0` y `120`, ambos incluidos.
- `precio_base(edad)`: si la edad es menor que `4`, devuelve `0`; si es menor que `12`, devuelve `6`; si es menor que `65`, devuelve `12`; en caso contrario devuelve `9`.
- `descuento_dia(precio, dia='entre_semana')`: si el día es `'miercoles'` (sin distinguir mayúsculas ni espacios sobrantes), devuelve el precio con un `40 %` de descuento; en cualquier otro caso devuelve el mismo precio.
- `precio_entrada(edad, dia='entre_semana')`: si la edad no es válida, devuelve `None`; si es válida, llama a las funciones anteriores y devuelve el precio final.

Prueba:

```python
print(precio_entrada(3))
print(precio_entrada(8))
print(precio_entrada(30, 'miercoles'))
print(precio_entrada(70))
print(precio_entrada(-5))
```

**Pista:** normaliza el día con `.strip().lower()` dentro de `descuento_dia`. Para la edad, crea una función auxiliar `es_edad_valida(edad)` que devuelva un booleano.

**Criterios de aceptación:** las salidas son `0`, `6`, `7.2`, `9` y `None`; las funciones no imprimen ni modifican datos externos; `precio_entrada` rechaza edades negativas, no enteras o mayores que 120.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

Contrato resumido: `es_edad_valida(edad)` recibe un número y devuelve `True` o `False` según esté entre 0 y 120; `precio_base(edad)` supone una edad válida y devuelve un número sin efectos; `descuento_dia(precio, dia)` devuelve el precio ajustado sin modificar nada; `precio_entrada(edad, dia)` valida, coordina y devuelve el precio o `None`.

```python
def es_edad_valida(edad):
    return 0 <= edad <= 120


def precio_base(edad):
    if edad < 4:
        return 0
    if edad < 12:
        return 6
    if edad < 65:
        return 12
    return 9


def descuento_dia(precio, dia='entre_semana'):
    dia = dia.strip().lower()
    if dia == 'miercoles':
        return precio - precio * 40 / 100
    return precio


def precio_entrada(edad, dia='entre_semana'):
    if not es_edad_valida(edad):
        return None
    base = precio_base(edad)
    return descuento_dia(base, dia)


print(precio_entrada(3))
print(precio_entrada(8))
print(precio_entrada(30, 'miercoles'))
print(precio_entrada(70))
print(precio_entrada(-5))
```

Salida esperada:

```text
0
6
7.2
9
None
```

#### Por qué funciona

`es_edad_valida` usa una comparación encadenada de Python (`0 <= edad <= 120`) que equivale a comprobar ambos límites. `precio_base` divide los tramos de edad con `if` sucesivos y devuelve el precio de cada tramo. `descuento_dia` normaliza el nombre del día, aplica el porcentaje solo si es miércoles y devuelve el precio en cualquier caso. `precio_entrada` valida primero, devuelve `None` si la edad no sirve y, si es válida, encadena las funciones de cálculo. El precio `0` de los niños menores de 4 años no se confunde con `None`: `0` es un precio válido y `None` significa edad inválida.

#### Conceptos utilizados

- Diseño por contrato y casos límite.
- Funciones con una responsabilidad y valores por defecto.
- Comparaciones encadenadas y `None` como valor de rechazo.
- Normalización de texto con `.strip()` y `.lower()`.

#### Errores habituales

- Usar `if not precio:` para rechazar un precio de `0` y tratar gratis como si fuera inválido.
- No validar la edad y aceptar `-5` o `130` como si fueran edades normales.
- Olvidar normalizar `'Miércoles'` o `' miercoles '` y no aplicar el descuento.
- Imprimir el error dentro de `precio_entrada` en lugar de devolver `None`, con lo que el contrato cambia según quien llame.
- Aplicar el descuento antes de elegir el tramo de edad y redondear de forma distinta.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Un script calcula el recibo de una compra, pero mezcla todos los pasos:

```python
precios = [12, 25.5, 30]
subtotal = 0
for precio in precios:
    subtotal = subtotal + precio
if subtotal >= 50:
    descuento = subtotal * 0.10
else:
    descuento = 0
if subtotal == 0 or subtotal >= 50:
    envio = 0
else:
    envio = 3.5
total = subtotal - descuento + envio
print(f'Subtotal: {subtotal:.2f} €')
print(f'Descuento: {descuento:.2f} €')
print(f'Envío: {envio:.2f} €')
print(f'Total: {total:.2f} €')
```

Refactorízalo en `recibo.py` con estas funciones:

1. `calcular_subtotal(precios)`: devuelve la suma sin modificar la lista.
2. `calcular_descuento(subtotal)`: devuelve el `10 %` del subtotal si el subtotal es mayor o igual que `50` y `0` en caso contrario.
3. `calcular_envio(subtotal)`: devuelve `0` si el subtotal es `0` o mayor o igual que `50`; en caso contrario devuelve `3.5`.
4. `generar_recibo(precios)`: devuelve un texto con las cuatro líneas del recibo usando las funciones anteriores. No imprime.

Prueba:

```python
print(generar_recibo([12, 25.5, 30]))
print('---')
print(generar_recibo([10, 5]))
print('---')
print(generar_recibo([]))
```

**Pista:** cada función debe tener un contrato claro. `generar_recibo` no repite fórmulas: llama a las otras tres y formatea con `.2f`.

**Criterios de aceptación:** las salidas son:

```text
Subtotal: 67.50 €
Descuento: 6.75 €
Envío: 0.00 €
Total: 60.75 €
---
Subtotal: 15.00 €
Descuento: 0.00 €
Envío: 3.50 €
Total: 18.50 €
---
Subtotal: 0.00 €
Descuento: 0.00 €
Envío: 0.00 €
Total: 0.00 €
```

Ninguna función imprime ni modifica la lista; `generar_recibo([])` no falla.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
def calcular_subtotal(precios):
    subtotal = 0
    for precio in precios:
        subtotal = subtotal + precio
    return subtotal


def calcular_descuento(subtotal):
    if subtotal >= 50:
        return subtotal * 0.10
    return 0


def calcular_envio(subtotal):
    if subtotal == 0 or subtotal >= 50:
        return 0
    return 3.5


def generar_recibo(precios):
    subtotal = calcular_subtotal(precios)
    descuento = calcular_descuento(subtotal)
    envio = calcular_envio(subtotal)
    total = subtotal - descuento + envio
    lineas = [
        f'Subtotal: {subtotal:.2f} €',
        f'Descuento: {descuento:.2f} €',
        f'Envío: {envio:.2f} €',
        f'Total: {total:.2f} €',
    ]
    return '\n'.join(lineas)


print(generar_recibo([12, 25.5, 30]))
print('---')
print(generar_recibo([10, 5]))
print('---')
print(generar_recibo([]))
```

Salida esperada:

```text
Subtotal: 67.50 €
Descuento: 6.75 €
Envío: 0.00 €
Total: 60.75 €
---
Subtotal: 15.00 €
Descuento: 0.00 €
Envío: 3.50 €
Total: 18.50 €
---
Subtotal: 0.00 €
Descuento: 0.00 €
Envío: 0.00 €
Total: 0.00 €
```

#### Por qué funciona

Cada función tiene una responsabilidad y un valor de retorno claro. `calcular_subtotal` usa un acumulador y no ordena ni modifica la lista. `calcular_descuento` y `calcular_envio` reciben el subtotal ya calculado, de modo que no repiten el recorrido. `generar_recibo` coordina las tres funciones, calcula el total en una variable local y compone el texto con una lista de líneas unida por `'\n'`. El caso vacío se resuelve sin condiciones especiales porque las tres funciones devuelven `0` para subtotal `0`; el envío también es `0` por la primera parte de su condición.

#### Conceptos utilizados

- Descomposición en funciones con una responsabilidad.
- Contratos: entradas, salidas, efectos y casos límite.
- Funciones que llaman a otras funciones.
- Formateo de texto y listas de líneas con `join()`.

#### Errores habituales

- Repetir el bucle de suma dentro de `calcular_descuento` o de `generar_recibo` en lugar de recibir el subtotal.
- Devolver `3.5` de envío cuando la compra está vacía: el contrato pide `0` para subtotal `0`.
- Hacer `print` dentro de `generar_recibo` y devolver `None`.
- Formatear los números con `round()` y perder los ceros finales en el texto.
- Modificar la lista con `precios.sort()` dentro de `calcular_subtotal`, cuando no es necesario ordenar.

</details>

### Ejercicio 4. Nivel 4 — Resolución

Diseña e implementa `inventario.py` para resumir un inventario representado como diccionario `{producto: unidades}`. Antes de codificar, define el contrato de cada función en un comentario.

Funciones:

1. `unidades_totales(inventario)`: devuelve la suma de todas las unidades.
2. `producto_mas_stock(inventario)`: devuelve el nombre del producto con más unidades. Si hay empate, devuelve el primero que aparece en el diccionario. Si el diccionario está vacío, devuelve `'sin productos'`.
3. `productos_bajo_minimo(inventario, minimo=5)`: devuelve una lista ordenada alfabéticamente con los productos cuya cantidad es menor que `minimo`.
4. `generar_informe(inventario)`: devuelve un texto con este formato o `'Sin productos registrados'` si el inventario está vacío:

```text
Productos: 4 | Unidades: 43
Más stock: Bolígrafo (20)
Bajo mínimo: Regla
```

Si no hay productos bajo el mínimo, la última línea debe decir `Bajo mínimo: ninguno`.

Prueba:

```python
inventario = {'Cuaderno': 8, 'Mochila': 12, 'Regla': 3, 'Bolígrafo': 20}
print(generar_informe(inventario))
print('---')
print(generar_informe({}))
print('---')
print(productos_bajo_minimo(inventario, 10))
print(inventario)
```

**Pista:** no modifiques el diccionario recibido. Para `producto_mas_stock`, inicializa el máximo en `-1` o en el primer par del diccionario y recorre `items()`. En `generar_informe` construye una lista de líneas y únelas con `'\n'`.

**Criterios de aceptación:** las salidas son:

```text
Productos: 4 | Unidades: 43
Más stock: Bolígrafo (20)
Bajo mínimo: Regla
---
Sin productos registrados
---
['Cuaderno', 'Regla']
{'Cuaderno': 8, 'Mochila': 12, 'Regla': 3, 'Bolígrafo': 20}
```

Ninguna función imprime, el diccionario original no cambia y un inventario vacío no provoca errores.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```python
def unidades_totales(inventario):
    total = 0
    for cantidad in inventario.values():
        total = total + cantidad
    return total


def producto_mas_stock(inventario):
    if len(inventario) == 0:
        return 'sin productos'
    mejor = ''
    maximo = -1
    for producto, cantidad in inventario.items():
        if cantidad > maximo:
            maximo = cantidad
            mejor = producto
    return mejor


def productos_bajo_minimo(inventario, minimo=5):
    bajos = []
    for producto, cantidad in inventario.items():
        if cantidad < minimo:
            bajos.append(producto)
    return sorted(bajos)


def generar_informe(inventario):
    if len(inventario) == 0:
        return 'Sin productos registrados'
    lineas = []
    lineas.append(f'Productos: {len(inventario)} | Unidades: {unidades_totales(inventario)}')
    nombre = producto_mas_stock(inventario)
    lineas.append(f'Más stock: {nombre} ({inventario[nombre]})')
    bajos = productos_bajo_minimo(inventario)
    if len(bajos) == 0:
        texto_bajos = 'ninguno'
    else:
        texto_bajos = ', '.join(bajos)
    lineas.append(f'Bajo mínimo: {texto_bajos}')
    return '\n'.join(lineas)


inventario = {'Cuaderno': 8, 'Mochila': 12, 'Regla': 3, 'Bolígrafo': 20}
print(generar_informe(inventario))
print('---')
print(generar_informe({}))
print('---')
print(productos_bajo_minimo(inventario, 10))
print(inventario)
```

Salida esperada:

```text
Productos: 4 | Unidades: 43
Más stock: Bolígrafo (20)
Bajo mínimo: Regla
---
Sin productos registrados
---
['Cuaderno', 'Regla']
{'Cuaderno': 8, 'Mochila': 12, 'Regla': 3, 'Bolígrafo': 20}
```

#### Por qué funciona

`unidades_totales` recorre solo los valores del diccionario y suma. `producto_mas_stock` trata el caso vacío antes de inicializar `maximo` en `-1`, de modo que cualquier cantidad no negativa supera el valor inicial; como usa `>` estricto, un empate conserva el primer producto encontrado. `productos_bajo_minimo` recopila los nombres que cumplen la condición y los devuelve ordenados con `sorted()`, que no modifica el diccionario. `generar_informe` comprueba el caso vacío, delega los cálculos en las otras funciones y compone el texto. Ninguna función imprime ni muta el inventario.

#### Conceptos utilizados

- Contratos y casos límite (diccionario vacío, empates, mínimo configurable).
- Descomposición en funciones de cálculo y de presentación.
- Recorrido de diccionarios con `values()` e `items()`.
- Listas, `sorted()` y `join()`.

#### Errores habituales

- Inicializar `maximo = 0` y fallar si todas las cantidades son `0` o negativas; usa `-1` o el primer elemento.
- Usar `>=` en la comparación del máximo y quedarse con el último producto en caso de empate, cuando el contrato pide el primero.
- Llamar a `producto_mas_stock` y luego intentar acceder a `inventario[nombre]` sin comprobar el caso vacío.
- Devolver una lista sin ordenar o modificar el diccionario al ordenar.
- Imprimir dentro de `generar_informe` y devolver `None`.
- Comprobar `if not inventario` está bien para un diccionario vacío, pero no confundir un diccionario con claves pero valores `0` con un diccionario vacío: `len(inventario)` es más explícito aquí.

</details>

### Reto opcional

Crea `biblioteca.py` con las funciones `buscar_libro(libros, titulo)`, `prestar_libro(libros, titulo)`, `devolver_libro(libros, titulo)` y `resumen_biblioteca(libros)` para gestionar esta lista:

```python
libros = [
    {'titulo': 'El principito', 'paginas': 96, 'prestado': False},
    {'titulo': 'Python para todos', 'paginas': 300, 'prestado': True},
    {'titulo': 'Breves respuestas', 'paginas': 250, 'prestado': False},
]
```

Reglas:

- `buscar_libro` busca por título sin distinguir mayúsculas ni espacios sobrantes y devuelve el diccionario del libro o `None`.
- `prestar_libro` devuelve `'no encontrado'` si el título no existe, `'ya estaba prestado'` si ya estaba prestado, o `'préstamo realizado'` si lo marca como prestado.
- `devolver_libro` devuelve `'no encontrado'`, `'no estaba prestado'` o `'devolución realizada'` según corresponda.
- `resumen_biblioteca` devuelve un texto como `3 libros, 1 prestados, 2 disponibles` (con el estado actual de los libros), contando todos los libros y los que están prestados o disponibles. Nunca modifica los libros.

Prueba:

```python
libros = [
    {'titulo': 'El principito', 'paginas': 96, 'prestado': False},
    {'titulo': 'Python para todos', 'paginas': 300, 'prestado': True},
    {'titulo': 'Breves respuestas', 'paginas': 250, 'prestado': False},
]
print(prestar_libro(libros, '  el principito '))
print(prestar_libro(libros, 'El principito'))
print(prestar_libro(libros, 'Desconocido'))
print(devolver_libro(libros, 'Python para todos'))
print(resumen_biblioteca(libros))
print([libro['titulo'] for libro in libros if libro['prestado']])
```

**Pista:** `prestar_libro` y `devolver_libro` pueden usar `buscar_libro` para no repetir la búsqueda. Piensa qué debe devolver cada función en el caso del libro inexistente y documenta el contrato con un comentario.

**Criterios de aceptación:** las salidas son, en orden:

```text
préstamo realizado
ya estaba prestado
no encontrado
devolución realizada
3 libros, 1 prestados, 2 disponibles
['El principito']
```

Cada función tiene una responsabilidad clara, modifica `libros` solo cuando la operación de préstamo o devolución es válida y no imprime.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
def buscar_libro(libros, titulo):
    buscado = titulo.strip().lower()
    for libro in libros:
        if libro['titulo'].strip().lower() == buscado:
            return libro
    return None


def prestar_libro(libros, titulo):
    libro = buscar_libro(libros, titulo)
    if libro is None:
        return 'no encontrado'
    if libro['prestado']:
        return 'ya estaba prestado'
    libro['prestado'] = True
    return 'préstamo realizado'


def devolver_libro(libros, titulo):
    libro = buscar_libro(libros, titulo)
    if libro is None:
        return 'no encontrado'
    if not libro['prestado']:
        return 'no estaba prestado'
    libro['prestado'] = False
    return 'devolución realizada'


def resumen_biblioteca(libros):
    prestados = 0
    for libro in libros:
        if libro['prestado']:
            prestados = prestados + 1
    disponibles = len(libros) - prestados
    return f'{len(libros)} libros, {prestados} prestados, {disponibles} disponibles'


libros = [
    {'titulo': 'El principito', 'paginas': 96, 'prestado': False},
    {'titulo': 'Python para todos', 'paginas': 300, 'prestado': True},
    {'titulo': 'Breves respuestas', 'paginas': 250, 'prestado': False},
]
print(prestar_libro(libros, '  el principito '))
print(prestar_libro(libros, 'El principito'))
print(prestar_libro(libros, 'Desconocido'))
print(devolver_libro(libros, 'Python para todos'))
print(resumen_biblioteca(libros))
print([libro['titulo'] for libro in libros if libro['prestado']])
```

Salida esperada:

```text
préstamo realizado
ya estaba prestado
no encontrado
devolución realizada
3 libros, 1 prestados, 2 disponibles
['El principito']
```

#### Por qué funciona

`buscar_libro` centraliza la normalización del título y devuelve el diccionario o `None`. `prestar_libro` y `devolver_libro` delegan la búsqueda y comprueban el estado antes de modificar el diccionario, de modo que las operaciones inválidas no cambian nada. `resumen_biblioteca` cuenta los prestados en un bucle y calcula los disponibles por diferencia. Cada función tiene una responsabilidad, un contrato explícito y un único motivo para cambiar.

#### Conceptos utilizados

- Descomposición y reutilización de funciones.
- Contratos con estados de éxito y error expresados como texto.
- Búsqueda en listas de diccionarios con normalización.
- Modificación controlada de datos y recuento con acumulador.

#### Errores habituales

- Modificar `libro['prestado']` antes de comprobar si ya estaba en ese estado y devolver un mensaje incorrecto.
- Repetir el bucle de búsqueda en las tres funciones en lugar de llamar a `buscar_libro`.
- Devolver `None` en lugar de un mensaje claro o devolver mensajes distintos a los acordados.
- Contar los disponibles con un bucle que se equivoque con los préstamos; usar `len(libros) - prestados` es directo y correcto.
- Cambiar los títulos a minúsculas dentro de los diccionarios al buscar; solo se normaliza la comparación, no los datos guardados.

</details>

## Integración con el proyecto longitudinal

El gestor de tareas todavía concentra las operaciones en el menú. Es el momento de extraerlas a funciones con una responsabilidad y de convertir el menú en una función `iniciar()` que coordina el flujo. El comportamiento debe ser el mismo que en la lección anterior.

Añade a `gestor.py` estas funciones de lógica:

```python
def buscar_por_id(tareas, id_buscado):
    por_id = {tarea['id']: tarea for tarea in tareas}
    return por_id.get(id_buscado)


def editar_titulo(tareas, id_buscado, nuevo_titulo):
    tarea = buscar_por_id(tareas, id_buscado)
    nuevo_titulo = nuevo_titulo.strip()
    if tarea is None or nuevo_titulo == '':
        return False
    tarea['titulo'] = nuevo_titulo
    return True


def alternar_hecha(tareas, id_buscado):
    tarea = buscar_por_id(tareas, id_buscado)
    if tarea is None:
        return None
    tarea['hecha'] = not tarea['hecha']
    return tarea['hecha']


def agregar_etiqueta(tareas, id_buscado, etiqueta):
    tarea = buscar_por_id(tareas, id_buscado)
    etiqueta = etiqueta.strip().lower()
    if tarea is None or etiqueta == '':
        return False
    tarea['etiquetas'].add(etiqueta)
    return True


def quitar_etiqueta(tareas, id_buscado, etiqueta):
    tarea = buscar_por_id(tareas, id_buscado)
    etiqueta = etiqueta.strip().lower()
    if tarea is None or etiqueta not in tarea['etiquetas']:
        return False
    tarea['etiquetas'].remove(etiqueta)
    return True


def eliminar_tarea(tareas, id_buscado):
    tarea = buscar_por_id(tareas, id_buscado)
    if tarea is None:
        return False
    tareas.remove(tarea)
    return True


def resumen_tareas(tareas):
    hechas = 0
    for tarea in tareas:
        if tarea['hecha']:
            hechas = hechas + 1
    etiquetas = set()
    for tarea in tareas:
        etiquetas.update(tarea['etiquetas'])
    pendientes = [tarea['titulo'] for tarea in tareas if not tarea['hecha']]
    return {
        'total': len(tareas),
        'hechas': hechas,
        'pendientes': len(tareas) - hechas,
        'etiquetas': sorted(etiquetas),
        'titulos_pendientes': pendientes,
    }
```

Observa las decisiones de diseño:

- `buscar_por_id` reconstruye el índice `{id: tarea}` a partir de la lista en cada llamada; así nunca queda desincronizado y la lista sigue siendo la fuente de verdad.
- `editar_titulo`, `alternar_hecha`, `agregar_etiqueta`, `quitar_etiqueta` y `eliminar_tarea` devuelven un booleano (o `None` si no existe) para que la interfaz pueda informar sin poner `print` dentro de la lógica.
- `resumen_tareas` devuelve un diccionario con los datos calculados; la interfaz decide cómo mostrarlos.

Envuelve el menú en una función `iniciar()` con las variables `tareas` y `siguiente_id` locales, y crea una función auxiliar `pedir_tarea(tareas)` para no repetir la lectura y validación del `id`:

```python
def pedir_tarea(tareas):
    texto_id = input('Id de la tarea: ').strip()
    if not texto_id.isdigit():
        print('El id debe ser un número entero.')
        return None
    tarea = buscar_por_id(tareas, int(texto_id))
    if tarea is None:
        print('Tarea no encontrada.')
    return tarea


def iniciar():
    tareas = [
        {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
        {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
    ]
    siguiente_id = 3
    opcion = ''
    while opcion != 'fin':
        print('--- Gestor de tareas ---')
        print('1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar')
        print('6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir')
        opcion = input('Opción: ').strip().lower()
        if opcion == '1':
            titulo = input('Título: ').strip()
            texto = input('Etiquetas separadas por comas (opcional): ').strip()
            if titulo == '':
                print('El título no puede estar vacío.')
            else:
                nueva = crear_tarea(siguiente_id, titulo, texto)
                tareas.append(nueva)
                print(f"Añadida con id {siguiente_id}: {titulo}")
                siguiente_id = siguiente_id + 1
        elif opcion == '2':
            if len(tareas) == 0:
                print('No hay tareas.')
            else:
                for tarea in tareas:
                    print(formatear_tarea(tarea))
        elif opcion == '3':
            texto = input('Texto a buscar: ')
            encontradas = buscar_por_texto(tareas, texto)
            if len(encontradas) == 0:
                print('Sin resultados.')
            else:
                for tarea in encontradas:
                    print(f"{tarea['id']}. {tarea['titulo']}")
        elif opcion == '4':
            tarea = pedir_tarea(tareas)
            if tarea is not None:
                nuevo = input('Nuevo título: ').strip()
                if nuevo == '':
                    print('El título no puede estar vacío.')
                else:
                    editar_titulo(tareas, tarea['id'], nuevo)
                    print('Título actualizado.')
        elif opcion == '5':
            tarea = pedir_tarea(tareas)
            if tarea is not None:
                estado = alternar_hecha(tareas, tarea['id'])
                texto_estado = 'hecha' if estado else 'pendiente'
                print(f"Ahora está {texto_estado}: {tarea['titulo']}")
        elif opcion == '6':
            tarea = pedir_tarea(tareas)
            if tarea is not None:
                etiqueta = input('Etiqueta: ').strip().lower()
                if agregar_etiqueta(tareas, tarea['id'], etiqueta):
                    print(f'Añadida la etiqueta: {etiqueta}')
                else:
                    print('La etiqueta no puede estar vacía.')
        elif opcion == '7':
            tarea = pedir_tarea(tareas)
            if tarea is not None:
                etiqueta = input('Etiqueta a quitar: ').strip().lower()
                if quitar_etiqueta(tareas, tarea['id'], etiqueta):
                    print(f'Quitada la etiqueta: {etiqueta}')
                else:
                    print('Esa etiqueta no está en la tarea.')
        elif opcion == '8':
            tarea = pedir_tarea(tareas)
            if tarea is not None:
                eliminar_tarea(tareas, tarea['id'])
                print(f"Eliminada: {tarea['titulo']}")
        elif opcion == '9':
            resumen = resumen_tareas(tareas)
            print(f"Total: {resumen['total']} | Hechas: {resumen['hechas']} | Pendientes: {resumen['pendientes']}")
            print(f"Etiquetas: {resumen['etiquetas']}")
            print(f"Pendientes: {resumen['titulos_pendientes']}")
        elif opcion == 'fin':
            print('Gestor cerrado.')
        else:
            print('Opción no válida.')


iniciar()
```

Con este cambio, el programa se comporta igual que antes, pero cada operación vive en una función pequeña, el menú se lee como una secuencia de pasos y las funciones se pueden probar sin escribir por consola. Puedes comprobarlo con este fragmento, que llama directamente a las funciones:

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
]
print(alternar_hecha(tareas, 1))
print(editar_titulo(tareas, 1, 'Comprar pan'))
print(agregar_etiqueta(tareas, 1, 'Urgente'))
print(quitar_etiqueta(tareas, 2, 'python'))
print(resumen_tareas(tareas))
print(eliminar_tarea(tareas, 2))
print(len(tareas))
```

Salida esperada:

```text
True
True
True
True
{'total': 2, 'hechas': 2, 'pendientes': 0, 'etiquetas': ['casa', 'estudio', 'urgente'], 'titulos_pendientes': []}
True
1
```

Prueba manualmente que estas operaciones del menú siguen funcionando: listar, buscar con espacios y mayúsculas, editar un título, marcar o desmarcar, añadir y quitar etiquetas, eliminar una tarea, mostrar el resumen y salir con `fin`. Prueba también un `id` no numérico, un `id` inexistente, un título vacío y una etiqueta vacía. La lógica de las opciones ya no está mezclada con el cálculo; en las próximas lecciones se separará en módulos.

## Resumen

Ideas clave:

- Una función debe tener una responsabilidad clara y un nombre que la describa sin ambigüedad.
- Descomponer es dividir el problema en funciones pequeñas que se puedan nombrar, entender y probar por separado.
- El contrato de una función incluye entradas, salida, efectos secundarios, invariantes y casos límite.
- Refactorizar es mejorar la estructura sin cambiar el comportamiento; se hace en pasos pequeños y comparando salidas.
- Las funciones de cálculo devuelven valores; las de presentación construyen la salida; las que modifican datos lo hacen de forma explícita.
- Los casos límite (lista vacía, cero, valores negativos, texto vacío) se piensan antes de codificar y se prueban.

Comprueba que puedes:

- Explicar por qué una función que calcula, imprime y modifica datos a la vez es difícil de mantener.
- Escribir el contrato de una función antes de implementarla.
- Detectar casos límite en un problema sencillo y decidir qué debe devolver la función.
- Refactorizar un script en funciones con una responsabilidad y comprobar que la salida no cambia.

## Mini-proyecto: boletín de notas

Crea `notas.py` para resumir las calificaciones de un grupo de estudiantes. Los datos son una lista de diccionarios con las claves `'nombre'` y `'nota'`. Las funciones no deben imprimir ni modificar la lista recibida.

1. `media_notas(registros)`: devuelve la media de las notas o `0` si la lista está vacía.
2. `mejor_estudiante(registros)`: devuelve el nombre del estudiante con la nota más alta; si hay empate, el primero que aparece en la lista; si está vacía, devuelve `'sin estudiantes'`.
3. `estudiantes_aprobados(registros, minimo=5)`: devuelve una lista ordenada alfabéticamente con los nombres cuya nota es mayor o igual que `minimo`.
4. `generar_boletin(registros)`: devuelve un texto con este formato exacto para los datos de ejemplo, o `'Sin estudiantes registrados'` si la lista está vacía:

```text
Estudiantes: 4 | Media: 6.70
Mejor: Lucía (9.0)
Aprobados: Ana, Carmen, Lucía
```

Si no hay aprobados, la última línea debe decir `Aprobados: ninguno`. La nota del mejor estudiante se muestra con un decimal; la media, con dos.

Antes de escribir cada función, escribe en un comentario su contrato: qué recibe, qué devuelve, si tiene efectos secundarios y qué casos límite contempla.

Prueba con:

```python
registros = [
    {'nombre': 'Ana', 'nota': 7.4},
    {'nombre': 'Bruno', 'nota': 4.1},
    {'nombre': 'Carmen', 'nota': 6.3},
    {'nombre': 'Lucía', 'nota': 9.0},
]
print(generar_boletin(registros))
print('---')
print(generar_boletin([]))
print('---')
print(generar_boletin([{'nombre': 'Mario', 'nota': 2.5}, {'nombre': 'Elena', 'nota': 2.5}]))
print('---')
print(estudiantes_aprobados(registros, 6))
print(registros)
```

**Criterios de aceptación:**

- La salida es exactamente:

  ```text
  Estudiantes: 4 | Media: 6.70
  Mejor: Lucía (9.0)
  Aprobados: Ana, Carmen, Lucía
  ---
  Sin estudiantes registrados
  ---
  Estudiantes: 2 | Media: 2.50
  Mejor: Mario (2.5)
  Aprobados: ninguno
  ---
  ['Ana', 'Carmen', 'Lucía']
  [{'nombre': 'Ana', 'nota': 7.4}, {'nombre': 'Bruno', 'nota': 4.1}, {'nombre': 'Carmen', 'nota': 6.3}, {'nombre': 'Lucía', 'nota': 9.0}]
  ```

- Cada función tiene una única responsabilidad y no imprime; solo el bloque de prueba usa `print`.
- La lista original conserva sus diccionarios, claves, valores y orden.
- El caso vacío, el empate y la ausencia de aprobados están resueltos sin errores.
- El código incluye comentarios breves con el contrato de cada función.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
# media_notas: recibe una lista de registros y devuelve la media de las notas.
# Con una lista vacía devuelve 0. No modifica la lista ni imprime.
def media_notas(registros):
    if len(registros) == 0:
        return 0
    total = 0
    for registro in registros:
        total = total + registro['nota']
    return total / len(registros)


# mejor_estudiante: devuelve el nombre con la nota más alta o 'sin estudiantes'.
# En empate conserva el primero; no modifica la lista ni imprime.
def mejor_estudiante(registros):
    if len(registros) == 0:
        return 'sin estudiantes'
    mejor = registros[0]
    for registro in registros[1:]:
        if registro['nota'] > mejor['nota']:
            mejor = registro
    return mejor['nombre']


# estudiantes_aprobados: devuelve una lista ordenada de nombres con nota >= minimo.
# No modifica la lista ni imprime; con una lista vacía devuelve [].
def estudiantes_aprobados(registros, minimo=5):
    aprobados = []
    for registro in registros:
        if registro['nota'] >= minimo:
            aprobados.append(registro['nombre'])
    return sorted(aprobados)


# generar_boletin: devuelve el texto del boletín; con [] devuelve el mensaje de vacío.
# No imprime ni modifica la lista.
def generar_boletin(registros):
    if len(registros) == 0:
        return 'Sin estudiantes registrados'
    media = media_notas(registros)
    mejor = mejor_estudiante(registros)
    nota_mejor = 0
    for registro in registros:
        if registro['nombre'] == mejor:
            nota_mejor = registro['nota']
            break
    aprobados = estudiantes_aprobados(registros)
    if len(aprobados) == 0:
        texto_aprobados = 'ninguno'
    else:
        texto_aprobados = ', '.join(aprobados)
    lineas = [
        f'Estudiantes: {len(registros)} | Media: {media:.2f}',
        f'Mejor: {mejor} ({nota_mejor:.1f})',
        f'Aprobados: {texto_aprobados}',
    ]
    return '\n'.join(lineas)


registros = [
    {'nombre': 'Ana', 'nota': 7.4},
    {'nombre': 'Bruno', 'nota': 4.1},
    {'nombre': 'Carmen', 'nota': 6.3},
    {'nombre': 'Lucía', 'nota': 9.0},
]
print(generar_boletin(registros))
print('---')
print(generar_boletin([]))
print('---')
print(generar_boletin([{'nombre': 'Mario', 'nota': 2.5}, {'nombre': 'Elena', 'nota': 2.5}]))
print('---')
print(estudiantes_aprobados(registros, 6))
print(registros)
```

Salida esperada:

```text
Estudiantes: 4 | Media: 6.70
Mejor: Lucía (9.0)
Aprobados: Ana, Carmen, Lucía
---
Sin estudiantes registrados
---
Estudiantes: 2 | Media: 2.50
Mejor: Mario (2.5)
Aprobados: ninguno
---
['Ana', 'Carmen', 'Lucía']
[{'nombre': 'Ana', 'nota': 7.4}, {'nombre': 'Bruno', 'nota': 4.1}, {'nombre': 'Carmen', 'nota': 6.3}, {'nombre': 'Lucía', 'nota': 9.0}]
```

#### Por qué funciona

Las cuatro funciones tienen responsabilidades separadas y su contrato está documentado. `media_notas` comprueba la lista vacía antes de dividir y evita el `ZeroDivisionError`. `mejor_estudiante` toma el primer registro como referencia y recorre el resto con un segmento `registros[1:]`; usa `>` estricto, así que un empate conserva al primero. `estudiantes_aprobados` filtra por el mínimo recibido, que por defecto es `5`, y devuelve una lista nueva ordenada con `sorted()` sin tocar la original. `generar_boletin` comprueba el vacío, delega los cálculos en las otras funciones y compone las líneas con una lista y `join()`. El bloque final solo presenta los resultados y comprueba los casos límite.

#### Conceptos utilizados

- Descomposición en funciones con una responsabilidad.
- Contratos documentados con comentarios.
- Recorrido de listas de diccionarios y segmentos de lista.
- Casos límite: lista vacía, empate y ausencia de aprobados.
- Formateo con f-strings, `sorted()` y `join()`.

#### Errores habituales

- Dividir entre `len(registros)` sin comprobar la lista vacía y provocar `ZeroDivisionError`.
- Usar `>=` al comparar la nota máxima y quedarse con el último estudiante en caso de empate.
- Inicializar el máximo en `0` si las notas pudieran ser negativas; es más seguro partir del primer registro.
- Ordenar la lista original con `.sort()` en lugar de devolver una lista nueva con `sorted()`.
- Imprimir dentro de las funciones de cálculo y devolver `None`.
- Formatear la media con un decimal por descuido; el contrato pide dos.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `inventario.py` y las versiones finales de los ejercicios; comprueba que cada salida coincide con la esperada.
2. Explica con tus palabras qué es el contrato de una función y qué diferencia hay entre una precondición y una postcondición.
3. Compara tu solución del mini-proyecto con la oculta y anota si alguna función mezclaba cálculo y presentación o si olvidaste algún caso límite.

Criterios de revisión: funciones con una sola responsabilidad y nombres expresivos, contratos claros, casos límite resueltos, ausencia de `print` en las funciones de cálculo y salidas idénticas a las esperadas.

**Estado:** lección «Descomposición», pendiente de autoevaluación. Unidad «Funciones y diseño modular» avanzando; siguiente lección: «Funciones como valores».

## Recursos

- [Defining Functions](https://docs.python.org/3/tutorial/controlflow.html#defining-functions): recordatorio de la sintaxis de funciones y del uso de docstrings para documentar el contrato.
- [PEP 8 — Function and Variable Names](https://peps.python.org/pep-0008/#function-and-variable-names): convenciones para nombrar funciones con verbos y en `snake_case`.
- [PEP 257 — Docstring Conventions](https://peps.python.org/pep-0257/): cómo escribir la primera frase de un docstring para describir qué hace una función.
- [Built-in Functions — sorted](https://docs.python.org/3/library/functions.html#sorted): devuelve una lista nueva ordenada sin modificar la original, útil en funciones que no deben tener efectos secundarios.
- [Glossary — first-class object](https://docs.python.org/3/glossary.html#term-first-class-object): contexto general sobre objetos de Python, útil para entender por qué las funciones se pueden componer.

---
title: 'Alcance'
description: 'Variables locales y globales, ámbito de los nombres, la palabra clave global y cómo evitar estado global innecesario.'
course: python
unit: 'Funciones y diseño modular'
order: 26
---

# Alcance

## Variables locales

Cuando una función crea una variable dentro de su cuerpo, esa variable solo existe mientras se ejecuta la llamada. Es una **variable local**: pertenece al ámbito de la función.

```python
def calcular_total(precio, cantidad):
    total = precio * cantidad
    return total


print(calcular_total(4, 3))
print(total)
```

Salida esperada (con el error final):

```text
12
```

Si se ejecuta el programa completo, Python muestra `12` y después se detiene con este error:

```text
NameError: name 'total' is not defined
```

La variable `total` existió dentro de `calcular_total`, pero cuando la función terminó su ámbito se cerró y el nombre desapareció. Desde fuera de la función no se puede leer ni modificar. Lo mismo ocurre con los parámetros: `precio` y `cantidad` también son variables locales de `calcular_total`.

Cada llamada crea sus propias variables locales. Si se llama a la función dos veces, la segunda llamada no ve los valores de la primera:

```python
def acumular(numero):
    parcial = numero * 10
    return parcial


print(acumular(2))
print(acumular(5))
```

Salida esperada:

```text
20
50
```

`parcial` se crea de nuevo en cada llamada con el valor correspondiente. No hay memoria entre llamadas salvo la que se pase por parámetros o se guarde en una estructura externa.

## Variables globales y constantes

Una variable creada fuera de cualquier función, en el nivel superior del archivo, es una **variable global**: está disponible en todo el módulo, también dentro de las funciones.

```python
IVA = 21


def precio_con_iva(precio):
    return precio + precio * IVA / 100


print(f'{precio_con_iva(100):.2f} €')
```

Salida esperada:

```text
121.00 €
```

La función lee `IVA` sin necesidad de declarar nada, porque Python busca primero en el ámbito local y, si no encuentra el nombre, en el ámbito global. Los nombres escritos en mayúsculas como `IVA` se usan por convención para **constantes**: valores que se definen una vez y no se modifican durante el programa. Leer una constante global desde una función no es peligroso y evita repetir el mismo número en varios sitios.

La situación cambia cuando una función intenta **asignar** un valor a una variable global. Si solo escribe `contador = contador + 1` dentro de la función, Python considera que `contador` es local durante toda la función y falla antes de usar el valor global:

```python
contador = 0


def sumar_uno():
    contador = contador + 1


sumar_uno()
```

El error termina así:

```text
UnboundLocalError: cannot access local variable 'contador' where it is not associated with a value
```

El mensaje significa que dentro de la función el nombre `contador` se trata como local porque aparece en una asignación, pero se intenta leer antes de darle un valor local. Para modificar una variable global hay que declararlo explícitamente con `global`:

```python
contador = 0


def sumar_uno():
    global contador
    contador = contador + 1


sumar_uno()
sumar_uno()
print(contador)
```

Salida esperada:

```text
2
```

`global contador` le dice a Python que el nombre `contador` de la función se refiere al del módulo, no a una variable local. Aunque el ejemplo funcione, suele ser una mala idea: cualquier función puede cambiar el valor en cualquier momento y el orden de las llamadas pasa a ser parte oculta del comportamiento del programa.

## Modificar un objeto global sin `global`

Hay una diferencia importante entre reasignar un nombre y modificar el contenido de un objeto. Si una lista o un diccionario globales se modifican con un método o con un índice, no hace falta `global`, porque no se está cambiando a qué apunta el nombre:

```python
tareas = []


def agregar(titulo):
    tareas.append(titulo)


agregar('Comprar leche')
print(tareas)
```

Salida esperada:

```text
['Comprar leche']
```

El código funciona, pero la función depende de una variable externa que no aparece en su firma. Quien lee `agregar('Comprar leche')` no ve que está modificando `tareas`, y si mañana se quiere usar la misma función con otra lista no se puede. Es un **estado global** oculto.

La alternativa es pasar la estructura como parámetro:

```python
def agregar(tareas, titulo):
    tareas.append(titulo)
    return tareas


pendientes = []
agregar(pendientes, 'Comprar leche')
print(pendientes)
```

Salida esperada:

```text
['Comprar leche']
```

Ahora la función declara explícitamente qué datos usa y quien llama decide sobre qué lista actúa. Modificar una lista recibida sigue siendo un efecto secundario que conviene documentar, pero al menos es un efecto visible en la llamada.

## Nombres que se tapan y `UnboundLocalError`

Si una función asigna a un nombre que también existe en el ámbito global, la variable local **tapa** a la global durante toda la función. Esto se conoce como **sombreado** de nombres:

```python
total = 100


def calcular():
    total = 50
    return total


print(calcular())
print(total)
```

Salida esperada:

```text
50
100
```

Dentro de `calcular`, `total` es una variable local porque se asigna en el cuerpo; el `total` global no se toca. Por eso `calcular()` devuelve `50` y fuera sigue valiendo `100`.

El sombreado se vuelve confuso cuando la función lee el nombre antes de asignarlo:

```python
total = 100


def mostrar():
    print(total)
    total = 50


mostrar()
```

Este programa produce el mismo `UnboundLocalError` que viste antes: como `total = 50` aparece en el cuerpo, Python decide que `total` es local en toda la función, y el `print(total)` intenta leer una variable local que todavía no tiene valor. Para evitarlo, usa nombres distintos o pasa el valor como parámetro. También conviene evitar nombres globales que coincidan con funciones integradas de Python, como `list`, `dict`, `str` o `sum`, porque dejarían de estar disponibles con su significado habitual.

## Pasar los datos y devolver resultados

La forma más segura de trabajar con funciones es que reciban todo lo que necesitan por parámetros y devuelvan el resultado con `return`. Así el estado no queda escondido: se ve en cada llamada.

Este es un contador con estado global:

```python
contador = 0


def incrementar():
    global contador
    contador = contador + 1


incrementar()
incrementar()
print(contador)
```

Y esta es la misma idea con el estado explícito:

```python
def incrementar(contador):
    return contador + 1


contador = 0
contador = incrementar(contador)
contador = incrementar(contador)
print(contador)
```

Ambos programas muestran `2`. La segunda versión es más fácil de probar y de razonar: `incrementar(5)` siempre devuelve `6`, sin depender de lo que haya ocurrido antes en otras partes del programa. Solo hay que acordarse de guardar el valor devuelto en la variable correspondiente.

## Ejemplo guiado

**Problema:** una tienda calcula el total de una compra con envío. El envío cuesta `4.50 €` y es gratis a partir de `50 €` de subtotal. El IVA es del `21 %` y se aplica al subtotal más el envío. Además, el programa debe evitar variables globales que cambien durante la ejecución.

**Datos de entrada:** tres compras con listas de precios distintas: `[12.5, 20]`, `[50]` y `[60, 15]`.

**Estrategia:** declarar solo constantes globales (`TARIFA_ENVIO`, `ENVIO_GRATIS` e `IVA`). Cada cálculo se hace en una función que recibe los precios o el subtotal y devuelve un valor. El bucle final imprime los resultados.

```python
TARIFA_ENVIO = 4.5
ENVIO_GRATIS = 50
IVA = 21


def calcular_subtotal(precios):
    subtotal = 0
    for precio in precios:
        subtotal = subtotal + precio
    return subtotal


def calcular_envio(subtotal):
    if subtotal >= ENVIO_GRATIS:
        return 0
    return TARIFA_ENVIO


def calcular_total(precios):
    subtotal = calcular_subtotal(precios)
    envio = calcular_envio(subtotal)
    base = subtotal + envio
    return base + base * IVA / 100


for precios in [[12.5, 20], [50], [60, 15]]:
    subtotal = calcular_subtotal(precios)
    envio = calcular_envio(subtotal)
    total = calcular_total(precios)
    print(f'Subtotal {subtotal:.2f} €, envío {envio:.2f} €, total {total:.2f} €')
```

Salida esperada:

```text
Subtotal 32.50 €, envío 4.50 €, total 44.77 €
Subtotal 50.00 €, envío 0.00 €, total 60.50 €
Subtotal 75.00 €, envío 0.00 €, total 90.75 €
```

**Lectura paso a paso:**

- `IVA`, `ENVIO_GRATIS` y `TARIFA_ENVIO` son constantes globales de solo lectura. Las funciones pueden consultarlas sin efectos ocultos.
- `calcular_subtotal` recibe una lista, la recorre y devuelve la suma. No conoce ninguna variable global.
- `calcular_envio` decide si el envío es gratis usando la constante `ENVIO_GRATIS`. Recibe el subtotal por parámetro.
- `calcular_total` llama a las funciones anteriores, suma el envío, aplica el IVA y devuelve el importe. No modifica `precios`.
- El bucle final pide los cálculos y presenta el resultado. Ninguna función necesita `global` ni modifica variables del programa principal.

**Modificación propuesta:** cambia `TARIFA_ENVIO` a `5.0` y comprueba que solo cambia la primera compra. Después cambia `ENVIO_GRATIS` a `80` y comprueba que la tercera compra pasa a pagar envío.

## Laboratorio práctico

**Objetivo:** comprobar la diferencia entre una variable local y una global, y transformar un contador global en una función que recibe y devuelve el estado.

**Archivo:** `alcance.py` en tu carpeta `python-curso`.

**Pasos:**

1. Escribe un contador con una variable global y una función que la modifica:

   ```python
   contador = 0


   def sumar_uno():
       global contador
       contador = contador + 1


   sumar_uno()
   sumar_uno()
   print(contador)
   ```

   Salida esperada:

   ```text
   2
   ```

2. Comenta la línea `global contador`, ejecuta de nuevo y lee el error. Después vuelve a ponerla. ¿Por qué falla si no se declara `global`?

3. Cambia el programa para que la función reciba el contador y devuelva el nuevo valor, sin usar `global`:

   ```python
   def sumar_uno(contador):
       return contador + 1


   contador = 0
   contador = sumar_uno(contador)
   contador = sumar_uno(contador)
   print(contador)
   print(sumar_uno(10))
   ```

   Salida esperada:

   ```text
   2
   11
   ```

4. Añade una función que cree una variable local llamada `total` y comprueba que no afecta a una variable `total` definida fuera:

   ```python
   total = 100


   def calcular():
       total = 25
       return total


   print(calcular())
   print(total)
   ```

   Salida esperada:

   ```text
   25
   100
   ```

**Resultado esperado:** entiendes por qué `global` no es necesario cuando se pasan los valores, que las variables locales desaparecen al terminar la función y que una variable local con el mismo nombre tapa a la global.

**Errores previsibles y pistas:**

- Si aparece `UnboundLocalError` al quitar `global`, es porque la función asigna al nombre y Python lo trata como local en toda la función. Pasa el contador como parámetro y devuelve el nuevo valor.
- Si `contador` no cambia fuera de la función después de llamar a `sumar_uno(contador)`, olvidaste guardar el resultado: `contador = sumar_uno(contador)`.
- Si dentro de la función usas `print(total)` antes de asignar `total = 25`, vuelves a provocar `UnboundLocalError`; asigna primero o usa otro nombre.

## Errores frecuentes y depuración

| Síntoma                                                                                              | Causa probable                                                          | Cómo localizarlo y corregirlo                                                          |
| ---------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------- | -------------------------------------------------------------------------------------- |
| `NameError: name 'total' is not defined`                                                             | Se intenta usar fuera de la función una variable local                  | Devuelve el valor con `return` y guárdalo en una variable del código que llama         |
| `UnboundLocalError: cannot access local variable 'contador' where it is not associated with a value` | Se asigna a un nombre global dentro de una función sin `global`         | Recibe el valor por parámetro y devuelve el nuevo valor; evita `global`                |
| `SyntaxError: name 'contador' is used prior to global declaration`                                   | Se usa la variable antes de la línea `global` en la misma función       | Mueve `global` al principio de la función o, mejor, rediseña la función sin él         |
| Una función cambia una lista global sin recibirla                                                    | Se modificó un objeto global con `append`, `add` o asignación por clave | Pasa la lista por parámetro y documenta si se modifica o se devuelve una copia         |
| Dos funciones parecen interferirse                                                                   | Una variable global compartida guarda estado entre llamadas             | Mantén el estado en una variable local del programa y pásalo como argumento            |
| Se define una función llamada `list`, `str` o `sum` y falla el código que las usa                    | El nombre global tapa la función integrada de Python                    | Renombra la variable o función con un nombre descriptivo que no colisione              |
| Una constante global cambia de valor durante la ejecución                                            | Se reasignó el nombre en alguna función                                 | Trata las constantes como solo lectura; si el valor varía, es un dato que debe pasarse |

> **Advertencia:** `global` permite que una función modifique una variable de cualquier parte del programa, pero elimina la trazabilidad. Si una función necesita un dato, pásalo por parámetro; si produce un resultado, devuélvelo con `return`.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** los nombres asignados dentro de una función son locales salvo que se declaren con `global`. Leer una variable global no requiere declararla, pero asignarla sí. Las variables locales dejan de existir al terminar la llamada.
- **Convención aceptada:** las constantes de configuración se escriben en mayúsculas en el nivel superior (`IVA`, `TARIFA_ENVIO`, `MAX_INTENTOS`). Los nombres de variables y funciones usan `snake_case`.
- **Preferencia de estilo:** evita `global` para compartir estado mutable. Pasa listas, diccionarios y contadores como parámetros y devuelve los resultados; si una función modifica una estructura, que se vea en la llamada.
- **Decisión de contexto:** en un script pequeño de un solo uso puede haber variables en el nivel superior que coordinan el flujo; lo importante es que las funciones no dependan de ellas a escondidas. Al crecer el programa, esas variables se guardan en funciones como `iniciar()` o se encapsulan en módulos y estructuras.

En un proyecto junior, un síntoma claro de mal diseño es una función que necesita `global` para funcionar. Casi siempre indica que el dato debería entrar por parámetro y salir por `return`. Las constantes globales de solo lectura son la excepción razonable.

> **Consejo:** antes de escribir `global`, pregúntate: ¿puedo pasar este valor como parámetro? ¿Puedo devolver el nuevo valor con `return`? Si la respuesta es sí, evita `global`.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice la salida exacta de este programa y explica el papel de `global` y del sombreado:

```python
valor = 10


def prueba():
    valor = 5
    return valor + 1


def modificar():
    global valor
    valor = valor + 2


print(prueba())
print(valor)
modificar()
print(valor)
print(prueba())
```

**Criterios de aceptación:** cuatro líneas de salida en el orden correcto y una explicación de por qué `prueba()` no cambia el `valor` global mientras `modificar()` sí lo hace.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

Salida esperada:

```text
6
10
12
6
```

- `prueba()` asigna `valor = 5` dentro de la función, así que crea una variable local que tapa la global. Devuelve `5 + 1 = 6` y no toca el `valor` global, que sigue siendo `10`.
- `modificar()` declara `global valor` y suma `2` al valor global, que pasa de `10` a `12`.
- La última llamada a `prueba()` vuelve a crear su variable local `5` y devuelve `6`; no lee el valor global porque el nombre `valor` está sombreado por la asignación local.

#### Por qué funciona

Python decide el ámbito de un nombre en una función según dónde se asigna. Si hay una asignación a `valor` dentro de `prueba`, `valor` es local en toda la función. En `modificar`, la declaración `global valor` indica que la asignación se refiere al nombre del módulo.

#### Conceptos utilizados

- Variables locales y globales.
- Sombreado de nombres.
- Declaración `global`.
- Funciones que devuelven valores.

#### Errores habituales

- Pensar que `prueba()` cambia el `valor` global: no lo hace porque `valor` es local en esa función.
- Creer que `modificar()` devuelve algo: modifica el global y no tiene `return`, así que devuelve `None` si se intenta usar su resultado.
- Olvidar que `global` debe escribirse antes de cualquier uso del nombre en la función.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea `envios.py` con estas constantes globales de solo lectura y una función:

```python
TARIFA_BASE = 3.5
COSTE_POR_KILO = 1.2
RECARGO_URGENTE = 2.5
RECARGO_INSULAR = 5.0
```

La función `calcular_envio(peso, urgente=False, zona='peninsula')` debe devolver:

- `TARIFA_BASE + peso * COSTE_POR_KILO` como importe inicial.
- Si `urgente` es `True`, sumar `RECARGO_URGENTE`.
- Si `zona` es `'insular'`, sumar `RECARGO_INSULAR`.

Prueba e imprime con formato de dos decimales:

```python
print(f'{calcular_envio(2):.2f} €')
print(f'{calcular_envio(2, urgente=True):.2f} €')
print(f'{calcular_envio(1, urgente=True, zona="insular"):.2f} €')
```

**Pista:** las constantes se leen directamente dentro de la función; no hace falta `global` porque no se asignan.

**Criterios de aceptación:** las salidas son `5.90 €`, `8.40 €` y `12.20 €`; la función no modifica ninguna variable global y acepta los argumentos por posición o por nombre.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
TARIFA_BASE = 3.5
COSTE_POR_KILO = 1.2
RECARGO_URGENTE = 2.5
RECARGO_INSULAR = 5.0


def calcular_envio(peso, urgente=False, zona='peninsula'):
    total = TARIFA_BASE + peso * COSTE_POR_KILO
    if urgente:
        total = total + RECARGO_URGENTE
    if zona == 'insular':
        total = total + RECARGO_INSULAR
    return total


print(f'{calcular_envio(2):.2f} €')
print(f'{calcular_envio(2, urgente=True):.2f} €')
print(f'{calcular_envio(1, urgente=True, zona="insular"):.2f} €')
```

Salida esperada:

```text
5.90 €
8.40 €
12.20 €
```

#### Por qué funciona

Las constantes están definidas en el ámbito global y la función solo las lee. El resultado se construye en una variable local `total` que empieza con la tarifa base y el coste por peso, y a la que se añaden los recargos según los parámetros opcionales. La función devuelve `total` y no cambia ninguna variable externa.

#### Conceptos utilizados

- Constantes globales de solo lectura.
- Funciones con parámetros opcionales.
- Variables locales.
- Condicionales y argumentos nombrados.

#### Errores habituales

- Usar `global total` cuando `total` puede ser local; no hace falta y ensucia la función.
- Reasignar una constante como `TARIFA_BASE = 5` dentro de la función: no modifica la global, crea una local que tapa el nombre y sorprende al lector.
- Olvidar `return` y dejar que la función devuelva `None`.
- Usar `zona = 'insular'` en lugar de `zona == 'insular'` dentro del `if`: asigna en vez de comparar.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

El siguiente programa usa una variable global para guardar el inventario y no valida cantidades:

```python
inventario = {}


def agregar(producto, cantidad):
    global inventario
    inventario[producto] = inventario.get(producto, 0) + cantidad


agregar('cuaderno', 10)
agregar('regla', 3)
print(inventario)
```

Reorganízalo en `almacen.py` para que:

1. `agregar_unidades(inventario, producto, cantidad)` reciba el diccionario por parámetro, devuelva `True` y sume la cantidad si `cantidad` es mayor que 0.
2. Si `cantidad` es cero o negativa, no modifique el inventario y devuelva `False`.
3. No se use `global` en ninguna función.

Prueba con este código:

```python
inventario = {}
print(agregar_unidades(inventario, 'cuaderno', 10))
print(agregar_unidades(inventario, 'cuaderno', -2))
print(agregar_unidades(inventario, 'regla', 3))
print(agregar_unidades(inventario, 'borrador', 0))
print(inventario)
```

**Pista:** la función modifica el diccionario recibido con `inventario[producto] = ...`; no necesita `global` porque el diccionario es un parámetro local que apunta al objeto de quien llama.

**Criterios de aceptación:** las salidas son `True`, `False`, `True`, `False` y `{'cuaderno': 10, 'regla': 3}`; el código no contiene la palabra `global` y las cantidades no positivas no alteran el diccionario.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
def agregar_unidades(inventario, producto, cantidad):
    if cantidad <= 0:
        return False
    inventario[producto] = inventario.get(producto, 0) + cantidad
    return True


inventario = {}
print(agregar_unidades(inventario, 'cuaderno', 10))
print(agregar_unidades(inventario, 'cuaderno', -2))
print(agregar_unidades(inventario, 'regla', 3))
print(agregar_unidades(inventario, 'borrador', 0))
print(inventario)
```

Salida esperada:

```text
True
False
True
False
{'cuaderno': 10, 'regla': 3}
```

#### Por qué funciona

El diccionario se pasa como argumento y se modifica a través del parámetro local `inventario`, que apunta al mismo objeto que el diccionario del programa principal. No se reasigna el nombre global, por lo que no hace falta `global`; de hecho, ya no existe una variable global de inventario. La validación devuelve `False` antes de tocar el diccionario cuando la cantidad no es positiva.

#### Conceptos utilizados

- Paso de argumentos mutables y modificación del objeto recibido.
- Variables locales y parámetros.
- Funciones que devuelven booleanos.
- Diccionarios y método `get()`.

#### Errores habituales

- Dejar `global inventario` y seguir usando la variable global: la función deja de servir para otros inventarios.
- Comprobar `cantidad < 0` y aceptar `0`, que no debe añadir nada.
- Crear un diccionario nuevo dentro de la función (`inventario = {}`) sin devolverlo: el diccionario del llamador queda vacío.
- Pensar que modificar un parámetro mutable requiere `global`: no es así; `global` solo afecta a la reasignación del nombre.

</details>

### Ejercicio 4. Nivel 3 — Resolución

Crea `cafeteria.py` con estas constantes y funciones:

- Constantes: `PRECIOS = {'cafe': 1.8, 'te': 1.5, 'zumo': 2.2}` y `DESCUENTO_SOCIO = 10`.
- `precio_bebida(tipo)`: devuelve el precio del tipo indicado en minúsculas o `0` si no existe. No debe modificar `PRECIOS`.
- `calcular_consumo(tipo, cantidad=1, socio=False)`: calcula el precio de la cantidad de bebidas y aplica el descuento de socio si corresponde. Devuelve el importe sin redondear.
- `resumen_cuenta(consumos)`: recibe una lista de tuplas `(tipo, cantidad, socio)` y devuelve un texto con el total formateado así: `Total: 12.69 €`. No debe modificar la lista.

Prueba con:

```python
consumos = [('cafe', 2, True), ('te', 1, False), ('zumo', 2, False)]
print(f'{calcular_consumo("cafe", 2, socio=True):.2f} €')
print(f'{calcular_consumo("agua", 1):.2f} €')
print(resumen_cuenta(consumos))
print(consumos)
```

**Pista:** `resumen_cuenta` puede recorrer las tuplas con `for tipo, cantidad, socio in consumos:` y acumular en una variable local. Las constantes se leen, no se reasignan.

**Criterios de aceptación:** las salidas son `3.24 €`, `0.00 €`, `Total: 9.14 €` y la lista `consumos` original sin cambios. El cálculo es: café `1.8 * 2 = 3.6` con 10 % de descuento `3.24`; té `1.5`; zumo `4.4`; total `3.24 + 1.5 + 4.4 = 9.14`.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```python
PRECIOS = {'cafe': 1.8, 'te': 1.5, 'zumo': 2.2}
DESCUENTO_SOCIO = 10


def precio_bebida(tipo):
    tipo = tipo.strip().lower()
    if tipo in PRECIOS:
        return PRECIOS[tipo]
    return 0


def calcular_consumo(tipo, cantidad=1, socio=False):
    base = precio_bebida(tipo) * cantidad
    if socio:
        base = base - base * DESCUENTO_SOCIO / 100
    return base


def resumen_cuenta(consumos):
    total = 0
    for tipo, cantidad, socio in consumos:
        total = total + calcular_consumo(tipo, cantidad, socio)
    return f'Total: {total:.2f} €'


consumos = [('cafe', 2, True), ('te', 1, False), ('zumo', 2, False)]
print(f'{calcular_consumo("cafe", 2, socio=True):.2f} €')
print(f'{calcular_consumo("agua", 1):.2f} €')
print(resumen_cuenta(consumos))
print(consumos)
```

Salida esperada:

```text
3.24 €
0.00 €
Total: 9.14 €
[('cafe', 2, True), ('te', 1, False), ('zumo', 2, False)]
```

#### Por qué funciona

`precio_bebida` normaliza el tipo y consulta el diccionario global `PRECIOS` sin modificarlo; si la clave no existe devuelve `0`. `calcular_consumo` multiplica el precio por la cantidad y aplica el descuento de socio sobre una variable local `base`. `resumen_cuenta` recorre la lista de tuplas, delega cada cálculo en `calcular_consumo` y acumula en `total`; no modifica `consumos`.

#### Conceptos utilizados

- Constantes globales de solo lectura, incluido un diccionario.
- Variables locales y acumuladores.
- Desempaquetado de tuplas en un bucle `for`.
- Funciones que llaman a otras funciones y formateo con f-strings.

#### Errores habituales

- Modificar `PRECIOS` dentro de `precio_bebida` para normalizar claves: no es necesario y cambiaría la constante global.
- No normalizar el tipo y fallar con `'Cafe'` o `' café '`: usa `.strip().lower()`.
- Sumar el total directamente sobre una variable global `total` en lugar de una variable local de `resumen_cuenta`.
- Calcular mal el descuento: primero se obtiene el precio base y después se resta el porcentaje a ese total, no al precio unitario antes de multiplicar por la cantidad (el resultado es equivalente si se aplica bien, pero separar los pasos evita errores).
- Devolver `None` en `resumen_cuenta` por olvidar `return`.

</details>

### Reto opcional

Crea `banca.py` con tres funciones que trabajen siempre con saldos pasados por parámetro y sin variables globales:

1. `depositar(saldo, importe)`: si `importe` es mayor que 0, devuelve `saldo + importe`; si no, devuelve el saldo sin cambios.
2. `retirar(saldo, importe)`: si `importe` es mayor que 0 y no supera el saldo, devuelve `saldo - importe`; si no, devuelve el saldo sin cambios.
3. `transferir(saldo_origen, saldo_destino, importe)`: si el importe es válido y hay saldo suficiente, devuelve una tupla `(saldo_origen - importe, saldo_destino + importe)`; si no, devuelve `(saldo_origen, saldo_destino)` sin cambios.

Prueba con:

```python
cuenta_a = 100
cuenta_b = 20
cuenta_a = depositar(cuenta_a, 50)
cuenta_a = retirar(cuenta_a, 200)
cuenta_a, cuenta_b = transferir(cuenta_a, cuenta_b, 40)
print(cuenta_a, cuenta_b)
print(depositar(100, -10))
print(retirar(30, 50))
```

**Pista:** para no repetir la condición de importe válido puedes crear una función auxiliar `es_importe_valido(importe)` que devuelva un booleano. `transferir` devuelve dos valores en una tupla y quien llama los desempaqueta.

**Criterios de aceptación:** la salida es `110 60`, después `100` y `30`; ninguna función usa `global` ni modifica variables externas; las operaciones inválidas dejan los saldos intactos.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
def es_importe_valido(importe):
    return importe > 0


def depositar(saldo, importe):
    if not es_importe_valido(importe):
        return saldo
    return saldo + importe


def retirar(saldo, importe):
    if not es_importe_valido(importe) or importe > saldo:
        return saldo
    return saldo - importe


def transferir(saldo_origen, saldo_destino, importe):
    if not es_importe_valido(importe) or importe > saldo_origen:
        return saldo_origen, saldo_destino
    return saldo_origen - importe, saldo_destino + importe


cuenta_a = 100
cuenta_b = 20
cuenta_a = depositar(cuenta_a, 50)
cuenta_a = retirar(cuenta_a, 200)
cuenta_a, cuenta_b = transferir(cuenta_a, cuenta_b, 40)
print(cuenta_a, cuenta_b)
print(depositar(100, -10))
print(retirar(30, 50))
```

Salida esperada:

```text
110 60
100
30
```

#### Por qué funciona

Cada función recibe los saldos actuales y devuelve los nuevos saldos; no guarda estado en variables globales. `transferir` devuelve una tupla con dos valores y la asignación múltiple `cuenta_a, cuenta_b = ...` actualiza ambas variables a la vez. Las comprobaciones se hacen antes de modificar nada, de modo que las operaciones inválidas devuelven exactamente los saldos recibidos.

#### Conceptos utilizados

- Estado explícito pasado por parámetro y devuelto con `return`.
- Funciones auxiliares y valores booleanos.
- Tuplas y desempaquetado en asignación múltiple.
- Condiciones combinadas con `or` y negación con `not`.

#### Errores habituales

- Modificar `saldo` antes de comprobar el importe y dejar efectos parciales en una operación inválida.
- Hacer `cuenta_a, cuenta_b = transferir(...)` y olvidar que la función devuelve una tupla; si se asigna a una sola variable se pierde el desempaquetado.
- Usar `global cuenta_a` dentro de una función: el objetivo del ejercicio es precisamente no hacerlo.
- Permitir retirar exactamente el saldo disponible: la condición correcta es `importe > saldo` para rechazar solo cuando supera, no cuando es igual.

</details>

## Integración con el proyecto longitudinal

En el gestor de tareas aparece un estado que antes se resolvía con una variable global: el contador de identificadores. Para mantener los identificadores estables sin usar `global`, el contador se pasa como argumento y el código principal se encarga de actualizarlo. Añade estas funciones a `gestor.py`:

```python
def leer_etiquetas(texto):
    etiquetas = set()
    if texto.strip() == '':
        return etiquetas
    for parte in texto.split(','):
        etiqueta = parte.strip().lower()
        if etiqueta != '':
            etiquetas.add(etiqueta)
    return etiquetas


def crear_tarea(id_tarea, titulo, texto_etiquetas=''):
    return {
        'id': id_tarea,
        'titulo': titulo.strip(),
        'hecha': False,
        'etiquetas': leer_etiquetas(texto_etiquetas),
    }
```

`leer_etiquetas` convierte un texto como `'Casa, Servicios'` en el conjunto `{'casa', 'servicios'}`; ignora partes vacías y normaliza espacios y mayúsculas. `crear_tarea` recibe el identificador ya decidido, crea el diccionario completo y lo devuelve; no modifica la lista de tareas ni lee variables globales.

En la opción 1 del menú, sustituye la creación manual del diccionario por una llamada a `crear_tarea` y actualiza el contador local del programa principal:

```python
    if opcion == '1':
        titulo = input('Título: ').strip()
        texto_etiquetas = input('Etiquetas separadas por comas (opcional): ').strip()
        if titulo == '':
            print('El título no puede estar vacío.')
        else:
            nueva = crear_tarea(siguiente_id, titulo, texto_etiquetas)
            tareas.append(nueva)
            print(f"Añadida con id {siguiente_id}: {nueva['titulo']}")
            siguiente_id = siguiente_id + 1
```

Puedes comprobar el comportamiento de las funciones nuevas sin abrir el menú:

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
]
siguiente_id = 3
nueva = crear_tarea(siguiente_id, 'Pagar la luz', 'Casa, Servicios')
tareas.append(nueva)
siguiente_id = siguiente_id + 1
print(nueva['id'])
print(nueva['titulo'])
print(sorted(nueva['etiquetas']))
print(siguiente_id)
```

Salida esperada:

```text
3
Pagar la luz
['casa', 'servicios']
4
```

El identificador `3` se asigna una sola vez y el contador `siguiente_id` vive en el código principal, no dentro de las funciones. El menú todavía está en el nivel superior del archivo; en la lección «Descomposición» se organizará en funciones y el contador pasará a ser una variable local de la función que coordina el programa.

## Resumen

Ideas clave:

- Una variable local nace y muere dentro de la función; no se puede leer desde fuera.
- Una variable global está disponible en todo el módulo, pero solo debe usarse para constantes de solo lectura cuando sea posible.
- Leer una global no requiere `global`; asignarla dentro de una función sí, y casi siempre es mejor evitarlo.
- Modificar una lista o un diccionario global no requiere `global`, pero sigue siendo estado oculto: es preferible pasarlo por parámetro.
- Si una función asigna a un nombre, ese nombre es local en toda la función; si se lee antes de asignarlo aparece `UnboundLocalError`.
- La forma recomendada es recibir los datos por parámetros y devolver los resultados con `return`.

Comprueba que puedes:

- Distinguir a simple vista una variable local de una global y predecir dónde se puede usar.
- Explicar por qué aparece `UnboundLocalError` y cómo corregirlo.
- Pasar un contador o una lista como parámetro en lugar de usar `global`.
- Identificar constantes globales legítimas y estado global innecesario.

## Mini-proyecto: registro de gastos

Crea `gastos.py` para registrar gastos personales sin usar variables globales mutables. Debe tener estas constantes y funciones:

- Constantes: `LIMITE_AVISO = 100` y `CATEGORIAS_VALIDAS = ('comida', 'transporte', 'ocio', 'general')`.
- `crear_gasto(concepto, importe, categoria='general')`: devuelve un diccionario con `'concepto'`, `'importe'` y `'categoria'`. Limpia los espacios del concepto y de la categoría y pasa la categoría a minúsculas. Si el concepto queda vacío o el importe es menor o igual que cero, devuelve `None`. Si la categoría no está en `CATEGORIAS_VALIDAS`, usa `'general'`.
- `agregar_gasto(gastos, gasto)`: si `gasto` es `None`, devuelve `False`; en caso contrario lo añade a la lista `gastos` y devuelve `True`.
- `total_gastos(gastos)`: devuelve la suma de los importes de todos los gastos.
- `filtrar_por_categoria(gastos, categoria)`: devuelve una lista nueva con los gastos cuya categoría coincide con la indicada, sin distinguir mayúsculas ni espacios.
- `resumen_gastos(gastos)`: devuelve un texto como `3 gastos, total 36.00 €, aviso: no`. El aviso es `'sí'` si el total supera `LIMITE_AVISO` y `'no'` en caso contrario.

Prueba con este código e imprime sus resultados:

```python
gastos = []
print(agregar_gasto(gastos, crear_gasto('Cena', 25.5, 'comida')))
print(agregar_gasto(gastos, crear_gasto('Metro', 1.5, 'TRANSPORTE')))
print(agregar_gasto(gastos, crear_gasto('Cine', 9, 'ocio')))
print(agregar_gasto(gastos, crear_gasto('', 10)))
print(agregar_gasto(gastos, crear_gasto('Regalo', -5)))
print(resumen_gastos(gastos))
print(filtrar_por_categoria(gastos, 'Comida'))
print(agregar_gasto(gastos, crear_gasto('Abono anual', 75, 'transporte')))
print(resumen_gastos(gastos))
```

**Criterios de aceptación:**

- La salida es exactamente:

  ```text
  True
  True
  True
  False
  False
  3 gastos, total 36.00 €, aviso: no
  [{'concepto': 'Cena', 'importe': 25.5, 'categoria': 'comida'}]
  True
  4 gastos, total 111.00 €, aviso: sí
  ```

- Ninguna función usa `global`.
- `gastos` se pasa como parámetro a las funciones que lo necesitan y solo se modifica cuando se añade un gasto válido.
- La categoría se normaliza y una categoría desconocida se convierte en `'general'`.
- Las funciones pueden probarse por separado con diccionarios y listas propios.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
LIMITE_AVISO = 100
CATEGORIAS_VALIDAS = ('comida', 'transporte', 'ocio', 'general')


def crear_gasto(concepto, importe, categoria='general'):
    concepto = concepto.strip()
    categoria = categoria.strip().lower()
    if concepto == '' or importe <= 0:
        return None
    if categoria not in CATEGORIAS_VALIDAS:
        categoria = 'general'
    return {'concepto': concepto, 'importe': importe, 'categoria': categoria}


def agregar_gasto(gastos, gasto):
    if gasto is None:
        return False
    gastos.append(gasto)
    return True


def total_gastos(gastos):
    total = 0
    for gasto in gastos:
        total = total + gasto['importe']
    return total


def filtrar_por_categoria(gastos, categoria):
    categoria = categoria.strip().lower()
    return [gasto for gasto in gastos if gasto['categoria'] == categoria]


def resumen_gastos(gastos):
    total = total_gastos(gastos)
    aviso = 'sí' if total > LIMITE_AVISO else 'no'
    return f'{len(gastos)} gastos, total {total:.2f} €, aviso: {aviso}'


gastos = []
print(agregar_gasto(gastos, crear_gasto('Cena', 25.5, 'comida')))
print(agregar_gasto(gastos, crear_gasto('Metro', 1.5, 'TRANSPORTE')))
print(agregar_gasto(gastos, crear_gasto('Cine', 9, 'ocio')))
print(agregar_gasto(gastos, crear_gasto('', 10)))
print(agregar_gasto(gastos, crear_gasto('Regalo', -5)))
print(resumen_gastos(gastos))
print(filtrar_por_categoria(gastos, 'Comida'))
print(agregar_gasto(gastos, crear_gasto('Abono anual', 75, 'transporte')))
print(resumen_gastos(gastos))
```

Salida esperada:

```text
True
True
True
False
False
3 gastos, total 36.00 €, aviso: no
[{'concepto': 'Cena', 'importe': 25.5, 'categoria': 'comida'}]
True
4 gastos, total 111.00 €, aviso: sí
```

#### Por qué funciona

Las constantes se leen desde las funciones sin modificarse. `crear_gasto` concentra la validación y la normalización; devuelve `None` cuando los datos no son válidos y un diccionario nuevo cuando sí lo son. `agregar_gasto` decide si el gasto se puede añadir y modifica la lista recibida como parámetro. `total_gastos` y `filtrar_por_categoria` trabajan con los datos recibidos sin tocar variables globales. `resumen_gastos` usa el total y el límite para decidir el texto del aviso. El estado del programa es la lista `gastos` del código principal, que se pasa explícitamente a cada función.

#### Conceptos utilizados

- Variables locales y constantes globales de solo lectura.
- Estado explícito pasado por parámetro.
- Funciones que devuelven diccionarios, booleanos, listas y textos.
- Validación con `None` y valores por defecto.
- Comprensión de listas y métodos de cadena.
- Funciones que llaman a otras funciones.

#### Errores habituales

- Declarar `global gastos` dentro de alguna función y acoplarla a una única lista externa.
- No normalizar la categoría y aceptar `'Transporte'` como diferente de `'transporte'`.
- Devolver `None` implícitamente en `agregar_gasto` cuando el gasto es inválido y luego intentar usar ese resultado como booleano sin ser consciente.
- Crear una lista nueva en `filtrar_por_categoria` y no devolverla.
- No pasar la lista `gastos` a `agregar_gasto` y modificar otra lista distinta.
- Usar `>=` en el aviso y activarlo justo en `100`, cuando el enunciado pide superar el límite.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `gastos.py` y las versiones finales de los ejercicios; comprueba que cada salida coincide con la esperada.
2. Explica con tus palabras por qué `global` no es necesario para leer una constante y por qué se evita para compartir una lista mutable.
3. Compara tu solución del mini-proyecto con la oculta y anota si alguna función dependía de una variable externa o si te costó pasar la lista como parámetro.

Criterios de revisión: ausencia de `global` salvo en ejemplos comparativos, constantes globales en mayúsculas y de solo lectura, estado pasado explícitamente, y salidas idénticas a las esperadas.

**Estado:** lección «Alcance», pendiente de autoevaluación. Unidad «Funciones y diseño modular» avanzando; siguiente lección: «Descomposición».

## Recursos

- [Python Scopes and Namespaces](https://docs.python.org/3/tutorial/classes.html#python-scopes-and-namespaces): explicación oficial de los ámbitos y espacios de nombres en Python.
- [The global statement](https://docs.python.org/3/reference/simple_stmts.html#the-global-statement): referencia del lenguaje sobre `global` y sus restricciones.
- [Naming and Binding](https://docs.python.org/3/reference/executionmodel.html#naming-and-binding): cómo Python decide si un nombre es local o global al compilar una función.
- [PEP 8 — Constants](https://peps.python.org/pep-0008/#constants): convención de nombres en mayúsculas para constantes.
- [Built-in Functions](https://docs.python.org/3/library/functions.html): lista de funciones integradas cuyos nombres conviene no sombrear.

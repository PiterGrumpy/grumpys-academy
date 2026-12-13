---
title: 'Diccionarios'
description: 'Claves y valores, acceso seguro con get, actualización, borrado, iteración, claves válidas y registros anidados.'
course: python
unit: 'Colecciones de datos'
order: 20
---

# Diccionarios

## Qué es un diccionario

Un **diccionario** es una colección de pares **clave–valor**. Cada clave identifica un valor, como el nombre de un contacto identifica su teléfono. Se escribe entre llaves, con la forma `clave: valor` y comas entre pares:

```python
contactos = {
    'Ana': '600111222',
    'Luis': '600333444',
    'Marta': '600555666',
}
print(contactos)
print(len(contactos))
print(type(contactos))
```

Salida esperada:

```text
{'Ana': '600111222', 'Luis': '600333444', 'Marta': '600555666'}
3
<class 'dict'>
```

Las claves son únicas: no puede haber dos pares con la misma clave. Los valores sí pueden repetirse. El diccionario vacío se escribe `{}` o `dict()`.

A diferencia de las listas, no se accede por posición sino por clave. Esa es la ventaja principal: no hace falta recordar en qué índice está cada dato.

```python
print(contactos['Ana'])
print(contactos['Marta'])
```

Salida esperada:

```text
600111222
600555666
```

Desde Python 3.7, los diccionarios conservan el orden de inserción al recorrerlos. Ese orden es una garantía del lenguaje, no una casualidad: si se añaden claves nuevas, se visitan al final.

## Acceder a los valores

Acceder con corchetes exige que la clave exista. Si no existe, el programa se detiene:

```python
contactos = {'Ana': '600111222'}
print(contactos['Luis'])
```

```text
KeyError: 'Luis'
```

Para consultar sin riesgo se usa `get()`, que devuelve `None` cuando la clave no está, o un valor por defecto si se indica:

```python
contactos = {'Ana': '600111222'}

print(contactos.get('Ana'))
print(contactos.get('Luis'))
print(contactos.get('Luis', 'sin teléfono'))
```

Salida esperada:

```text
600111222
None
sin teléfono
```

`None` es el valor que representa «no hay nada». Es distinto de la cadena vacía `''` o del número `0`: esos son valores reales.

> **Consejo:** usa `get()` cuando la ausencia de la clave sea un caso normal (buscar un contacto que puede no existir) y los corchetes cuando la clave deba existir obligatoriamente.

## Añadir, actualizar y borrar

Asignar a una clave que no existe la crea; asignar a una que ya existe cambia su valor:

```python
contactos = {'Ana': '600111222', 'Luis': '600333444'}

contactos['Marta'] = '600555666'
contactos['Ana'] = '600999000'

print(contactos)
```

Salida esperada:

```text
{'Ana': '600999000', 'Luis': '600333444', 'Marta': '600555666'}
```

Para eliminar hay tres formas:

```python
contactos = {'Ana': '600111222', 'Luis': '600333444', 'Marta': '600555666'}

del contactos['Luis']
telefono = contactos.pop('Marta')
print(telefono)
print(contactos)
```

Salida esperada:

```text
600555666
{'Ana': '600111222'}
```

- `del diccionario[clave]` borra el par y no devuelve nada. Falla con `KeyError` si la clave no existe.
- `pop(clave)` borra y devuelve el valor. Falla con `KeyError` si la clave no existe, salvo que se indique un valor por defecto: `contactos.pop('Luis', None)`.
- `clear()` vacía el diccionario entero.

El operador `in` comprueba si existe una **clave**, no un valor:

```python
contactos = {'Ana': '600111222'}

print('Ana' in contactos)
print('600111222' in contactos)
```

Salida esperada:

```text
True
False
```

Esa distinción es importante al validar entradas: `if nombre in contactos:` comprueba si el nombre está registrado, aunque el teléfono sea otro.

## Recorrer un diccionario

Recorrer un diccionario directamente devuelve sus claves:

```python
contactos = {'Ana': '600111222', 'Luis': '600333444'}

for nombre in contactos:
    print(nombre)
```

Salida esperada:

```text
Ana
Luis
```

Para los valores está `values()`, y para ambos a la vez, `items()`:

```python
for telefono in contactos.values():
    print(telefono)

for nombre, telefono in contactos.items():
    print(f'{nombre}: {telefono}')
```

Salida esperada:

```text
600111222
600333444
Ana: 600111222
Luis: 600333444
```

`items()` devuelve pares en forma de tuplas, así que se desempaqueta igual que en la lección anterior. También se pueden convertir las vistas en listas:

```python
print(list(contactos.keys()))
print(list(contactos.values()))
```

Salida esperada:

```text
['Ana', 'Luis']
['600111222', '600333444']
```

> **Advertencia:** no añadas ni elimines claves mientras recorres el diccionario con un `for`. Python lanza `RuntimeError: dictionary changed size during iteration`. Si necesitas borrar durante el recorrido, recorre una copia: `for nombre in list(contactos):`.

## Claves válidas

Una clave debe ser **hashable**: un valor que no cambia y que Python puede identificar de forma estable. Los textos, los números y las tuplas de valores inmutables sirven; las listas, los conjuntos y los propios diccionarios no.

```python
distancias = {
    ('Madrid', 'Toledo'): 71,
    ('Sevilla', 'Córdoba'): 141,
}
print(distancias[('Madrid', 'Toledo')])
```

Salida esperada:

```text
71
```

```python
malo = {[1, 2]: 'valor'}
```

```text
TypeError: unhashable type: 'list'
```

La razón es que una lista puede cambiar, y si cambiara su contenido dejaría de ser localizable como clave. Una tupla, al ser inmutable, no tiene ese problema. Esa es una de las aplicaciones prácticas de la lección anterior.

Los valores, en cambio, pueden ser de cualquier tipo: textos, números, listas, tuplas e incluso otros diccionarios.

## Diccionarios anidados y listas de diccionarios

Un diccionario puede guardar otro diccionario como valor. Así se modela un registro con varios campos:

```python
contactos = {
    'ana': {'nombre': 'Ana', 'telefono': '600111222', 'ciudad': 'Madrid'},
    'luis': {'nombre': 'Luis', 'telefono': '600333444', 'ciudad': 'Sevilla'},
}

print(contactos['ana']['ciudad'])
contactos['ana']['ciudad'] = 'Toledo'
print(contactos['ana'])
```

Salida esperada:

```text
Madrid
{'nombre': 'Ana', 'telefono': '600111222', 'ciudad': 'Toledo'}
```

Se accede en dos pasos: primero la clave externa y después la interna. El diccionario interior es mutable, así que se puede actualizar sin reemplazarlo.

La otra forma habitual es una **lista de diccionarios**, donde cada diccionario es un registro y la lista mantiene el orden:

```python
tareas = [
    {'titulo': 'Comprar leche', 'hecha': False},
    {'titulo': 'Estudiar Python', 'hecha': True},
]

print(tareas[0]['titulo'])
tareas[0]['hecha'] = True
print(tareas[0])
```

Salida esperada:

```text
Comprar leche
{'titulo': 'Comprar leche', 'hecha': True}
```

Esta estructura es la base de la versión del gestor de tareas que se construirá al final de la unidad.

## Ejemplo guiado

**Problema:** gestionar una agenda de contactos con un diccionario, añadir una persona, actualizar un teléfono y eliminar otra.

**Datos de entrada:** `Ana` y `Luis` con sus teléfonos.

**Estrategia:** crear el diccionario, añadir una clave nueva, actualizar otra existente, borrar una y recorrer los pares con `items()`.

```python
agenda = {'Ana': '600111222', 'Luis': '600333444'}

agenda['Marta'] = '600555666'
agenda['Luis'] = '600777888'
del agenda['Ana']

for nombre, telefono in agenda.items():
    print(f'{nombre}: {telefono}')

print(f'Contactos: {len(agenda)}')
```

Salida esperada:

```text
Luis: 600777888
Marta: 600555666
Contactos: 2
```

**Lectura paso a paso:**

- `agenda['Marta'] = ...` no existía, así que crea un par nuevo al final.
- `agenda['Luis'] = ...` ya existía, así que sustituye el valor y conserva la posición de inserción.
- `del agenda['Ana']` elimina el par completo.
- `items()` devuelve `('Marta', '600555666')` y después `('Luis', '600777888')`; el bucle los desempaqueta.
- `len(agenda)` cuenta pares, no caracteres.

**Modificación propuesta:** añade `agenda['Ana'] = '600123123'` al final y explica por qué Ana aparece ahora en última posición.

## Laboratorio práctico

**Objetivo:** usar un diccionario como contador y comprobar cómo `get()` evita un `KeyError`.

**Archivo:** `conteo.py` en tu carpeta de proyecto.

**Pasos:**

1. Crea el archivo con este contenido:

   ```python
   texto = 'python es facil y python es claro'
   conteo = {}

   for palabra in texto.split():
       conteo[palabra] = conteo.get(palabra, 0) + 1

   for palabra, veces in conteo.items():
       print(f'{palabra}: {veces}')
   ```

2. Ejecuta el archivo y comprueba esta salida:

   ```text
   python: 2
   es: 2
   facil: 1
   y: 1
   claro: 1
   ```

3. Cambia el texto por `'hola hola adios'` y comprueba que `hola` vale `2`.

4. Sustituye `conteo.get(palabra, 0)` por `conteo[palabra]` y observa el `KeyError` en la primera palabra. Después deshaz el cambio.

**Resultado esperado:** cada palabra aparece una vez con su frecuencia, y la versión con corchetes falla porque la clave todavía no existe.

**Errores previsibles y pistas:**

- Si todas las palabras valen `1`, revisa que la asignación esté dentro del bucle.
- Si aparece `KeyError`, estabas usando corchetes en lugar de `get()` para leer una clave que aún no existe.
- Si el texto se separa mal, comprueba que usas `split()` sin argumentos, que separa por espacios.

## Errores frecuentes y depuración

| Síntoma                                                  | Causa probable                                     | Cómo localizarlo y corregirlo                                     |
| -------------------------------------------------------- | -------------------------------------------------- | ----------------------------------------------------------------- |
| `KeyError: 'Luis'`                                       | Se accede con corchetes a una clave inexistente    | Comprueba con `in` o usa `get()`                                  |
| `TypeError: unhashable type: 'list'`                     | Se intenta usar una lista como clave               | Convierte la clave en tupla o usa otro identificador              |
| `'600111222' in contactos` devuelve `False`              | `in` busca claves, no valores                      | Recorre `values()` o invierte la estructura del diccionario       |
| `RuntimeError: dictionary changed size during iteration` | Se borra o añade una clave mientras se recorre     | Recorre una copia con `list(diccionario)`                         |
| `pop()` detiene el programa                              | La clave no existe y no se pasó valor por defecto  | Usa `pop(clave, None)` o comprueba antes con `in`                 |
| Al actualizar, el orden cambia                           | Se borró y se volvió a crear la clave              | Una asignación conserva el orden; `del` y alta lo mueven al final |
| Se espera `None` y llega una cadena vacía                | `get()` solo devuelve `None` si la clave no existe | Distingue ausencia de valor vacío en la lógica de validación      |

> **Advertencia:** `None` no se muestra como texto al imprimir un diccionario completo, pero sí aparece si se imprime directamente: `print(contactos.get('Luis'))` escribe `None`. No lo confundas con el texto `'None'`.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** las claves son únicas, deben ser hashables y se conservan en orden de inserción.
- **Convención aceptada:** usar claves descriptivas y estables (`'ana'`, `'telefono'`) en lugar de posiciones numéricas cuando el acceso es por nombre.
- **Preferencia de estilo:** recorrer con `items()` cuando se necesitan clave y valor; usar `get()` para consultas que admiten ausencia.
- **Decisión de contexto:** un diccionario es la estructura natural para buscar por identificador; una lista lo es para mantener orden y permitir duplicados.

En un proyecto junior, un diccionario bien elegido elimina muchas búsquedas lineales. Si el código busca repetidamente «la tarea cuyo id es…», probablemente convenga un diccionario indexado por id.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice la salida y explica por qué `'goma' in stock` es `True` aunque `stock['goma']` no se use:

```python
stock = {'lapiz': 10, 'goma': 5}
stock['lapiz'] = stock['lapiz'] - 3
print(stock.get('regla', 0))
print('goma' in stock)
del stock['goma']
print(len(stock))
```

**Criterios de aceptación:** tres líneas correctas y una frase sobre qué comprueba `in`.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```text
0
True
1
```

#### Por qué funciona

`stock['lapiz'] - 3` calcula `7` y lo guarda en la misma clave. `get('regla', 0)` no encuentra la clave y devuelve el valor por defecto `0`. `'goma' in stock` comprueba si existe la **clave** `goma`, y existe, con independencia de que se lea o no su valor. Al borrarla, queda solo `lapiz` y `len` devuelve `1`.

#### Conceptos utilizados

- Acceso y actualización por clave.
- `get()` con valor por defecto.
- Pertenencia de claves con `in`.
- `del` y `len()`.

#### Errores habituales

- Creer que `get()` modifica el diccionario: solo devuelve el valor por defecto.
- Pensar que `in` busca el valor `5`: busca la clave `goma`.
- Esperar un `KeyError` de `get()` cuando la clave no existe.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Escribe `precios.py` con un diccionario de precios y otro de cantidades. Calcula el total de la compra recorriendo `items()` y avisa si algún producto no tiene precio.

**Datos:** `precios = {'pan': 1.2, 'leche': 0.95, 'huevos': 2.5}` y `compra = {'pan': 2, 'leche': 1, 'huevos': 6}`.

**Criterios de aceptación:** se muestra `Total: 18.35` y no aparece ningún aviso.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
precios = {'pan': 1.2, 'leche': 0.95, 'huevos': 2.5}
compra = {'pan': 2, 'leche': 1, 'huevos': 6}

total = 0
for producto, cantidad in compra.items():
    if producto in precios:
        total = total + precios[producto] * cantidad
    else:
        print(f'Sin precio: {producto}')

print(f'Total: {total:.2f}')
```

Salida esperada:

```text
Total: 18.35
```

#### Por qué funciona

El diccionario de la compra guarda la cantidad de cada producto; el de precios, su precio unitario. El bucle recorre la compra y, para cada producto, comprueba que la clave existe antes de multiplicar. El acumulador empieza en `0` y el formato `:.2f` muestra dos decimales.

#### Conceptos utilizados

- Dos diccionarios relacionados por clave.
- `items()` para recorrer pares.
- `in` para comprobar claves.
- Acumulador y formato de números.

#### Errores habituales

- Recorrer `precios.items()` en lugar de la compra y multiplicar cantidades inexistentes.
- Usar `precios[producto]` sin comprobar la clave y provocar `KeyError`.
- Sumar precios sin multiplicar por la cantidad.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Escribe `inventario_dict.py` con `inventario = {'cuaderno': 12, 'boligrafo': 30, 'regla': 5}`. Debe pedir un producto, mostrar sus unidades si existe, permitir cambiar la cantidad y eliminar el producto, informando en cada caso de si existía.

**Criterios de aceptación:** buscar `regla` muestra `5`; actualizarla a `10` cambia solo ese valor; eliminar `boligrafo` reduce el diccionario y una segunda búsqueda informa de que no existe.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
inventario = {'cuaderno': 12, 'boligrafo': 30, 'regla': 5}

nombre = input('Producto: ').strip().lower()
if nombre in inventario:
    print(f'{nombre}: {inventario[nombre]} unidades')

texto = input('Nueva cantidad (Enter para no cambiar): ').strip()
if texto != '' and nombre in inventario:
    if texto.isdigit():
        inventario[nombre] = int(texto)
        print('Cantidad actualizada.')
    else:
        print('La cantidad debe ser un número entero.')

if nombre in inventario:
    del inventario[nombre]
    print(f'Eliminado: {nombre}')
else:
    print('El producto no existe.')

print(inventario)
```

Diálogo de consola:

```text
Producto: regla
regla: 5 unidades
Nueva cantidad (Enter para no cambiar): 10
Cantidad actualizada.
Eliminado: regla
{'cuaderno': 12, 'boligrafo': 30}
```

#### Por qué funciona

La clave del diccionario es el nombre en minúsculas, así que `lower()` permite escribir `Regla` o `regla`. Cada operación comprueba antes con `in` para no provocar `KeyError`; la actualización se hace por asignación directa y la eliminación con `del`. `isdigit()` valida el texto antes de convertirlo con `int()`.

#### Conceptos utilizados

- Diccionario como almacén clave–valor.
- `in`, asignación, `del`.
- Validación de entrada y conversión.
- Normalización con `lower()` y `strip()`.

#### Errores habituales

- Eliminar sin comprobar y detener el programa con `KeyError`.
- Convertir a `int()` sin validar: `int('diez')` lanza `ValueError`.
- Usar `inventario[nombre] = int(texto)` cuando el producto no existe: crearía una clave nueva sin avisar.
- Guardar el nombre con mayúsculas y no encontrarlo después.

</details>

### Reto opcional

Escribe `frecuencias.py` que cuente las palabras de `'sol luna sol mar sol luna'` con un diccionario y muestre la palabra más frecuente. Si hay empate, debe quedarse con la primera que alcanzó el máximo.

**Criterio de aceptación:** se muestra el conteo completo, `sol: 3`, `luna: 2`, `mar: 1` y `Más frecuente: sol`.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
texto = 'sol luna sol mar sol luna'
conteo = {}

for palabra in texto.split():
    conteo[palabra] = conteo.get(palabra, 0) + 1

for palabra, veces in conteo.items():
    print(f'{palabra}: {veces}')

mas_frecuente = ''
maximo = 0
for palabra, veces in conteo.items():
    if veces > maximo:
        maximo = veces
        mas_frecuente = palabra

print(f'Más frecuente: {mas_frecuente}')
```

Salida esperada:

```text
sol: 3
luna: 2
mar: 1
Más frecuente: sol
```

#### Por qué funciona

`get(palabra, 0) + 1` lee el conteo actual o `0` si es la primera aparición, y guarda el resultado en la misma clave. El segundo bucle busca el máximo con una comparación estricta `>`, de modo que un empate no reemplaza al primero que alcanzó ese valor.

#### Conceptos utilizados

- Diccionario como contador.
- `get()` con valor por defecto.
- `items()` para recorrer clave y valor.
- Búsqueda del máximo con dos variables.

#### Errores habituales

- Usar `>=` en la comparación y quedarse con el último empate.
- Inicializar `maximo` en `0` si los conteos pudieran ser negativos (aquí no ocurre).
- Contar caracteres en lugar de palabras: hay que usar `split()`.

</details>

## Integración con el proyecto longitudinal

La lista de tuplas se convierte en una **lista de diccionarios**. Cada tarea gana un identificador estable y campos con nombre:

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': False},
    {'id': 3, 'titulo': 'Llamar a Ana', 'hecha': True},
]
```

El listado ya no depende del título ni de la posición para identificar una tarea:

```python
for tarea in tareas:
    estado = 'hecha' if tarea['hecha'] else 'pendiente'
    print(f"{tarea['id']}. {tarea['titulo']} — {estado}")
```

Buscar devuelve la tarea completa y actualizar cambia solo el campo necesario:

```python
buscada = input('Título a buscar: ').strip().lower()
encontrada = None
for tarea in tareas:
    if tarea['titulo'].lower() == buscada:
        encontrada = tarea
        break

if encontrada is None:
    print('Tarea no encontrada')
else:
    encontrada['hecha'] = not encontrada['hecha']
    print(f"Actualizada: {encontrada['titulo']}")
```

`encontrada` es una referencia al diccionario dentro de la lista: al modificarlo, el cambio queda en la lista. Para añadir se usa `siguiente_id = 4` y `tareas.append({'id': siguiente_id, ...})`; para borrar, se busca el diccionario y se elimina con `remove()` o por posición. El identificador estable resuelve el problema de los índices cambiantes de la versión con tuplas.

## Resumen

Ideas clave:

- Un diccionario guarda pares clave–valor; las claves son únicas y conservan el orden de inserción.
- Se accede con `diccionario[clave]`; `get()` evita el `KeyError` y admite un valor por defecto.
- Asignar crea o actualiza; `del`, `pop()` y `clear()` eliminan.
- `in` comprueba claves, no valores.
- Se recorre con `keys()`, `values()` e `items()`; `items()` permite desempaquetar clave y valor.
- Las claves deben ser hashables; las listas no sirven, las tuplas sí.
- Una lista de diccionarios modela registros y es la base del gestor de tareas.

Comprueba que puedes:

- Crear un diccionario, consultar una clave ausente sin romper el programa y actualizar un valor.
- Recorrer pares con `items()` y explicar por qué `in` no busca valores.
- Usar un diccionario como contador con `get()`.
- Modelar un contacto con un diccionario anidado y acceder a sus campos.

## Mini-proyecto: agenda de contactos

Crea `agenda.py` con contactos guardados en un diccionario cuyas claves son el nombre en minúsculas y cuyos valores son diccionarios con `nombre`, `telefono` y `ciudad`. Debe empezar con Ana (Madrid) y Luis (Sevilla) y ofrecer un menú con estas opciones:

1. Añadir un contacto pidiendo nombre, teléfono y ciudad.
2. Buscar un contacto por nombre y mostrar todos sus datos.
3. Actualizar el teléfono o la ciudad de un contacto existente.
4. Eliminar un contacto.
5. Listar todos los contactos.
6. Salir con el centinela `fin`.

**Criterios de aceptación:**

- No se admiten nombres vacíos ni contactos duplicados.
- El teléfono debe contener solo dígitos; usa `isdigit()`.
- Buscar un nombre inexistente informa sin provocar `KeyError`.
- Actualizar permite dejar un campo como estaba pulsando Enter.
- El listado usa `items()` y muestra nombre, teléfono y ciudad.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
contactos = {
    'ana': {'nombre': 'Ana', 'telefono': '600111222', 'ciudad': 'Madrid'},
    'luis': {'nombre': 'Luis', 'telefono': '600333444', 'ciudad': 'Sevilla'},
}

opcion = ''
while opcion != 'fin':
    print('--- Agenda ---')
    print('1. Añadir | 2. Buscar | 3. Actualizar | 4. Eliminar | 5. Listar | fin. Salir')
    opcion = input('Opción: ').strip().lower()

    if opcion == '1':
        nombre = input('Nombre: ').strip()
        telefono = input('Teléfono: ').strip()
        ciudad = input('Ciudad: ').strip()
        clave = nombre.lower()
        if nombre == '' or ciudad == '':
            print('El nombre y la ciudad son obligatorios.')
        elif not telefono.isdigit():
            print('El teléfono debe contener solo dígitos.')
        elif clave in contactos:
            print('Ese contacto ya existe.')
        else:
            contactos[clave] = {
                'nombre': nombre,
                'telefono': telefono,
                'ciudad': ciudad,
            }
            print(f'Añadido: {nombre}')
    elif opcion == '2':
        clave = input('Nombre a buscar: ').strip().lower()
        if clave in contactos:
            contacto = contactos[clave]
            print(f"{contacto['nombre']}: {contacto['telefono']} ({contacto['ciudad']})")
        else:
            print('Contacto no encontrado.')
    elif opcion == '3':
        clave = input('Nombre a actualizar: ').strip().lower()
        if clave not in contactos:
            print('Contacto no encontrado.')
        else:
            contacto = contactos[clave]
            telefono = input('Nuevo teléfono (Enter para no cambiar): ').strip()
            ciudad = input('Nueva ciudad (Enter para no cambiar): ').strip()
            if telefono != '':
                if telefono.isdigit():
                    contacto['telefono'] = telefono
                else:
                    print('Teléfono no válido; se mantiene el anterior.')
            if ciudad != '':
                contacto['ciudad'] = ciudad
            print('Contacto actualizado.')
    elif opcion == '4':
        clave = input('Nombre a eliminar: ').strip().lower()
        if clave in contactos:
            eliminado = contactos.pop(clave)
            print(f"Eliminado: {eliminado['nombre']}")
        else:
            print('Contacto no encontrado.')
    elif opcion == '5':
        for contacto in contactos.values():
            print(f"{contacto['nombre']}: {contacto['telefono']} ({contacto['ciudad']})")
    elif opcion == 'fin':
        print('Agenda cerrada.')
    else:
        print('Opción no válida.')
```

Diálogo de consola con las opciones `2`, `1` y `fin`:

```text
--- Agenda ---
1. Añadir | 2. Buscar | 3. Actualizar | 4. Eliminar | 5. Listar | fin. Salir
Opción: 2
Nombre a buscar: luis
Luis: 600333444 (Sevilla)
--- Agenda ---
1. Añadir | 2. Buscar | 3. Actualizar | 4. Eliminar | 5. Listar | fin. Salir
Opción: 1
Nombre: Marta
Teléfono: 600555666
Ciudad: Toledo
Añadido: Marta
--- Agenda ---
1. Añadir | 2. Buscar | 3. Actualizar | 4. Eliminar | 5. Listar | fin. Salir
Opción: fin
Agenda cerrada.
```

#### Por qué funciona

La clave externa es el nombre normalizado, lo que hace que `Ana`, `ana` y `ANA` apunten al mismo contacto; el valor es un diccionario con los campos, de modo que actualizar un teléfono no exige reconstruir el registro entero. Todas las consultas comprueban `in` antes de acceder, así que un nombre desconocido produce un mensaje y no un `KeyError`. El alta valida nombre, ciudad y teléfono antes de crear la entrada.

#### Conceptos utilizados

- Diccionario anidado.
- Claves normalizadas con `lower()`.
- `in`, `pop()` y acceso por clave.
- `values()` e `items()` para listar.
- Validación con `strip()` e `isdigit()`.
- Menú con centinela.

#### Errores habituales

- Guardar la clave sin `lower()` y crear contactos duplicados con distinta capitalización.
- Acceder a `contactos[clave]` sin comprobar `in` y detener el programa.
- Reemplazar el diccionario interno entero al actualizar y perder campos que no se pidieron.
- Validar el teléfono después de haber creado el contacto.
- Usar `pop()` sin valor por defecto sobre una clave que puede no existir.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `agenda.py`, busca `luis`, añade `Marta` y actualiza solo su ciudad. Comprueba que el teléfono se conserva.
2. Explica la diferencia entre `contactos['ana']`, `contactos.get('ana')` y `'ana' in contactos`.
3. Compara tu solución con la oculta y anota si el acceso anidado o la comprobación de claves te costaron más.

Criterios de revisión: claves únicas y normalizadas, consultas sin `KeyError`, actualizaciones parciales correctas y listado completo.

**Estado:** lección «Diccionarios», pendiente de autoevaluación. Siguiente lección: «Conjuntos».

## Recursos

- [Dictionaries](https://docs.python.org/3/tutorial/datastructures.html#dictionaries): explicación oficial de los diccionarios y sus operaciones básicas.
- [Mapping Types — dict](https://docs.python.org/3/library/stdtypes.html#mapping-types-dict): referencia completa de métodos y comportamiento.
- [Data Structures](https://docs.python.org/3/tutorial/datastructures.html): contexto general de las colecciones de Python.

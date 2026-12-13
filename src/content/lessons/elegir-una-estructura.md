---
title: 'Elegir una estructura'
description: 'Criterios para elegir listas, tuplas, diccionarios y conjuntos, coste intuitivo, estructuras anidadas y modelado de datos.'
course: python
unit: 'Colecciones de datos'
order: 23
---

# Elegir una estructura

## Criterios de elección

Python ofrece cuatro colecciones básicas y ninguna es «la mejor»: cada una responde a una necesidad distinta. Antes de escribir código conviene hacerse cuatro preguntas:

1. **¿Importa el orden?** Si necesitas conservar la secuencia de llegada o acceder por posición, la respuesta apunta a una lista o una tupla.
2. **¿Puede haber duplicados?** Si no, un conjunto elimina la posibilidad de repetir y simplifica las comprobaciones.
3. **¿Cómo vas a buscar?** Si buscas por un identificador (nombre, id, código), un diccionario evita recorrer la colección.
4. **¿Vas a modificar la colección?** Si los datos son fijos, una tupla comunica esa intención; si cambian, una lista, un diccionario o un conjunto.

| Estructura  | Orden          | Duplicados    | Acceso principal | Mutable | Uso típico                                |
| ----------- | -------------- | ------------- | ---------------- | ------- | ----------------------------------------- |
| Lista       | Sí             | Sí            | Índice           | Sí      | Secuencias, colas, registros ordenados    |
| Tupla       | Sí             | Sí            | Índice           | No      | Registros fijos, claves de diccionario    |
| Diccionario | Sí (inserción) | Claves únicas | Clave            | Sí      | Búsqueda por identificador, registros     |
| Conjunto    | No             | No            | Pertenencia      | Sí      | Unicidad, etiquetas, operaciones de grupo |

La tabla resume el contrato de cada una. El resto de la lección aplica esos criterios a problemas concretos.

## Coste intuitivo de las operaciones

No hace falta conocer el análisis formal de algoritmos para elegir bien, pero sí una intuición: **no todas las operaciones cuestan lo mismo**.

- Acceder a `lista[3]` es inmediato: Python calcula la posición y va directamente.
- Añadir al final con `append()` también es barato.
- Comprobar `valor in lista` obliga a recorrer los elementos, uno por uno, hasta encontrarlo.
- Comprobar `valor in conjunto` o `clave in diccionario` localiza el valor sin recorrer toda la colección.

Por eso, si el programa comprueba pertenencia muchas veces sobre una colección grande, convertir una lista en un conjunto puede cambiar mucho las cosas:

```python
pedidos = ['pan', 'leche', 'pan', 'huevos']
unicos = set(pedidos)

print('leche' in pedidos)
print('leche' in unicos)
```

Salida esperada:

```text
True
True
```

El resultado es el mismo, pero el segundo está pensado para esa pregunta. La diferencia se nota con miles de elementos; con cuatro, no se aprecia.

> **Consejo:** no optimices antes de tiempo. Con colecciones pequeñas, elige la estructura que mejor exprese el problema. Cuando el tamaño crezca, el criterio de pertenencia y búsqueda por clave será el que marque la diferencia.

El diccionario y el conjunto no garantizan un orden de recorrido útil para presentar datos. Si necesitas mostrar una secuencia estable, ordena al final con `sorted()` o usa una lista.

## Estructuras anidadas

Las colecciones pueden contener otras colecciones. Esa composición permite modelar datos reales sin crear tipos nuevos.

Un **diccionario de diccionarios** representa un catálogo con campos por elemento:

```python
inventario = {
    'cuaderno': {'precio': 2.5, 'stock': 12},
    'boligrafo': {'precio': 1.2, 'stock': 30},
    'regla': {'precio': 0.8, 'stock': 5},
}

print(inventario['cuaderno']['precio'])
inventario['cuaderno']['stock'] = inventario['cuaderno']['stock'] - 3
print(inventario['cuaderno'])
```

Salida esperada:

```text
2.5
{'precio': 2.5, 'stock': 9}
```

La clave externa identifica el producto y el diccionario interno guarda sus campos. Se accede en dos pasos y se actualiza solo el campo necesario.

Un **diccionario de listas** agrupa elementos por categoría:

```python
por_categoria = {
    'casa': ['Comprar leche', 'Regar plantas'],
    'estudio': ['Estudiar Python'],
}

por_categoria['casa'].append('Pagar la luz')
print(por_categoria['casa'])
```

Salida esperada:

```text
['Comprar leche', 'Regar plantas', 'Pagar la luz']
```

Una **lista de diccionarios** conserva el orden de los registros y permite campos con nombre. Es la estructura habitual para tareas, pedidos o contactos:

```python
pedidos = [
    {'cliente': 'Ana', 'productos': ['pan', 'leche'], 'total': 2.15},
    {'cliente': 'Luis', 'productos': ['café'], 'total': 4.5},
]

print(pedidos[0]['cliente'])
pedidos[0]['total'] = 2.35
print(pedidos[0])
```

Salida esperada:

```text
Ana
{'cliente': 'Ana', 'productos': ['pan', 'leche'], 'total': 2.35}
```

También se puede guardar un conjunto dentro de un diccionario, como las etiquetas de una tarea. La combinación es válida siempre que cada nivel tenga una responsabilidad clara: la lista mantiene el orden, el diccionario describe el registro y el conjunto evita etiquetas repetidas.

> **Advertencia:** anidar sin criterio produce estructuras difíciles de recorrer. Si para llegar a un dato necesitas tres o cuatro pasos y no sabes qué representa cada nivel, probablemente el modelo necesita simplificarse.

## Modelar datos sencillos

Modelar es decidir qué estructura representa cada concepto antes de escribir las operaciones. Un buen punto de partida es describir el dato en una frase y subrayar las preguntas que se harán sobre él.

Ejemplo: «Una agenda guarda contactos y quiero buscar por nombre». La búsqueda por nombre sugiere un diccionario con el nombre como clave. Si además quiero conservar el orden de alta, el diccionario ya lo hace desde Python 3.7.

Ejemplo: «Un inventario guarda productos con precio y stock, y quiero listarlos en el orden en que se añadieron». Una lista de diccionarios conserva el orden y da nombre a los campos. Si la búsqueda por producto es frecuente, se puede añadir un índice aparte:

```python
productos = [
    {'nombre': 'cuaderno', 'precio': 2.5, 'stock': 12},
    {'nombre': 'boligrafo', 'precio': 1.2, 'stock': 30},
]
por_nombre = {producto['nombre']: producto for producto in productos}

print(por_nombre['regla'] if 'regla' in por_nombre else 'No existe')
```

Salida esperada:

```text
No existe
```

El índice es un diccionario que apunta a los mismos diccionarios de la lista. No duplica los datos: los dos caminos llevan al mismo registro. Esa técnica se usa mucho para buscar por identificador sin renunciar al orden.

> **Consejo:** escribe primero tres operaciones concretas («añadir», «buscar por id», «listar pendientes») y elige la estructura que las haga más simples. Si el modelo no facilita las operaciones principales, está mal elegido.

## Ejemplo guiado

**Problema:** calcular el valor total de un inventario, detectar los productos con poco stock y actualizar uno de ellos.

**Datos de entrada:** un diccionario de diccionarios con precio y stock por producto.

**Estrategia:** recorrer `values()` para el valor total, `items()` para filtrar por stock y acceder en dos pasos para actualizar.

```python
inventario = {
    'cuaderno': {'precio': 2.5, 'stock': 12},
    'boligrafo': {'precio': 1.2, 'stock': 30},
    'regla': {'precio': 0.8, 'stock': 5},
}

valor_total = 0
for datos in inventario.values():
    valor_total = valor_total + datos['precio'] * datos['stock']

bajos = [nombre for nombre, datos in inventario.items() if datos['stock'] < 10]
inventario['regla']['stock'] = 8

print(f'Valor total: {valor_total:.2f}')
print(f'Stock bajo: {sorted(bajos)}')
print(inventario['regla'])
```

Salida esperada:

```text
Valor total: 70.00
Stock bajo: ['regla']
{'precio': 0.8, 'stock': 8}
```

**Lectura paso a paso:**

- `inventario.values()` devuelve los diccionarios internos; cada uno tiene `precio` y `stock`.
- La multiplicación se hace por producto y se acumula en `valor_total`.
- La comprensión recorre `items()` para tener el nombre y los datos, y filtra por el stock.
- `inventario['regla']['stock'] = 8` actualiza un campo del diccionario interno sin reemplazar el registro.
- `sorted(bajos)` ordena los nombres solo para mostrarlos.

**Modificación propuesta:** añade `'goma': {'precio': 0.5, 'stock': 40}` y comprueba cómo cambia el valor total. Después baja el stock de `cuaderno` a `9` y predice si entra en la lista de stock bajo.

## Laboratorio práctico

**Objetivo:** recorrer un diccionario anidado y actualizar un campo interno sin sustituir el registro completo.

**Archivo:** `biblioteca.py` en tu carpeta de proyecto.

**Pasos:**

1. Crea el archivo con este contenido:

   ```python
   biblioteca = {
       '978-1': {'titulo': 'El Quijote', 'prestado': False},
       '978-2': {'titulo': 'Cien años de soledad', 'prestado': False},
   }

   biblioteca['978-2']['prestado'] = True

   for isbn, datos in biblioteca.items():
       estado = 'prestado' if datos['prestado'] else 'disponible'
       print(f"{isbn}: {datos['titulo']} ({estado})")
   ```

2. Ejecuta el archivo y comprueba esta salida:

   ```text
   978-1: El Quijote (disponible)
   978-2: Cien años de soledad (prestado)
   ```

3. Añade un tercer libro con `'978-3': {'titulo': 'Rayuela', 'prestado': False}` y comprueba que aparece al final.

4. Cambia `False` por `True` en el primer libro y observa que solo cambia su estado.

**Resultado esperado:** tres libros con su estado, y el cambio de uno sin afectar a los demás.

**Errores previsibles y pistas:**

- Si `datos['titulo']` falla, revisa que cada valor sea un diccionario y no una cadena.
- Si al añadir el tercer libro se sustituye otro, comprueba que la clave `978-3` sea nueva.
- Si el estado no cambia, revisa que estás modificando `datos['prestado']` y no una variable local.

## Errores frecuentes y depuración

| Síntoma                                          | Causa probable                                                   | Cómo localizarlo y corregirlo                             |
| ------------------------------------------------ | ---------------------------------------------------------------- | --------------------------------------------------------- |
| El programa busca por id y recorre toda la lista | Se eligió una lista para un acceso por clave                     | Construye un índice `{id: registro}` o usa un diccionario |
| Se pierden elementos repetidos                   | Se usó un conjunto sin necesitar unicidad                        | Usa una lista si los duplicados son datos válidos         |
| El orden de presentación cambia                  | Se recorre un conjunto o se confía en un diccionario sin ordenar | Ordena al mostrar con `sorted()` o guarda una lista       |
| `TypeError: unhashable type`                     | Se usa una lista como clave o etiqueta                           | Convierte a tupla o usa otro identificador                |
| Un cambio en un registro afecta a otro           | Dos claves apuntan a la misma lista o diccionario                | Copia el registro interno si debe ser independiente       |
| La estructura tiene demasiados niveles           | Se anidó sin modelar                                             | Describe cada nivel y elimina los que no aportan          |
| `KeyError` al acceder a un campo anidado         | Falta una clave intermedia                                       | Comprueba con `in` en cada nivel o usa `get()`            |

> **Advertencia:** un índice `{id: registro}` y la lista de registros comparten los mismos objetos. Si actualizas un campo a través del índice, el cambio se ve en la lista, y eso suele ser lo deseado. Si necesitas independencia, tendrás que copiar el registro de forma explícita.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** elige la colección por su contrato (orden, unicidad, acceso, mutabilidad), no por costumbre.
- **Convención aceptada:** lista para secuencias, diccionario para búsqueda por clave, conjunto para unicidad y tupla para registros fijos.
- **Preferencia de estilo:** modelar primero con nombres claros y operaciones concretas; añadir índices solo si la búsqueda lo justifica.
- **Decisión de contexto:** en un proyecto junior, una estructura simple y bien nombrada vale más que una optimización prematura.

Documentar la estructura en un comentario breve o en el README del proyecto ayuda a quien llega después: «`tareas` es una lista de diccionarios; `por_id` es un índice que apunta a los mismos objetos». Esa frase evita muchos errores.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Elige la estructura más adecuada para cada caso y justifica la decisión en una frase:

1. Los dorsales de los corredores en el orden de llegada, con posibles repeticiones.
2. Las etiquetas únicas de un blog.
3. El teléfono de cada contacto, buscando por nombre.
4. Las coordenadas fijas de un punto.
5. Una lista de pedidos con cliente, productos y total.

**Criterios de aceptación:** cinco elecciones coherentes y una justificación basada en orden, unicidad, acceso o mutabilidad.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

1. **Lista**: importa el orden de llegada y puede haber dorsales repetidos.
2. **Conjunto**: solo interesan las etiquetas únicas y no su orden.
3. **Diccionario**: la búsqueda por nombre es acceso por clave.
4. **Tupla**: dos valores fijos que forman una unidad y no deben cambiar.
5. **Lista de diccionarios**: conserva el orden de los pedidos y cada pedido tiene campos con nombre.

#### Por qué funciona

Cada elección se apoya en una propiedad del contrato: la lista mantiene orden y duplicados; el conjunto garantiza unicidad; el diccionario busca por clave; la tupla protege un registro fijo. La lista de diccionarios combina orden y campos nombrados.

#### Conceptos utilizados

- Criterios de orden, unicidad, acceso y mutabilidad.
- Colecciones anidadas.
- Modelado de registros.

#### Errores habituales

- Elegir un conjunto para los dorsales y perder el orden de llegada.
- Usar una lista para buscar teléfonos por nombre y recorrerla en cada consulta.
- Usar un diccionario para un punto fijo, cuando una tupla expresa mejor la inmutabilidad.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Escribe `inventario_anidado.py` con el inventario del ejemplo guiado. Calcula el valor total, obtén una lista ordenada de productos con stock menor que `10`, actualiza el stock de `regla` a `8` y elimina `boligrafo` después de comprobar que existe.

**Criterios de aceptación:** valor total `70.00`; stock bajo `['regla']`; tras la actualización, `regla` muestra `8`; tras eliminar, quedan dos productos y una segunda eliminación informa de que no existe.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
inventario = {
    'cuaderno': {'precio': 2.5, 'stock': 12},
    'boligrafo': {'precio': 1.2, 'stock': 30},
    'regla': {'precio': 0.8, 'stock': 5},
}

valor_total = 0
for datos in inventario.values():
    valor_total = valor_total + datos['precio'] * datos['stock']

bajos = sorted([nombre for nombre, datos in inventario.items() if datos['stock'] < 10])
inventario['regla']['stock'] = 8

print(f'Valor total: {valor_total:.2f}')
print(f'Stock bajo: {bajos}')
print(inventario['regla'])

for nombre in ['boligrafo', 'boligrafo']:
    if nombre in inventario:
        del inventario[nombre]
        print(f'Eliminado: {nombre}')
    else:
        print(f'No existe: {nombre}')

print(f'Productos restantes: {len(inventario)}')
```

Salida esperada:

```text
Valor total: 70.00
Stock bajo: ['regla']
{'precio': 0.8, 'stock': 8}
Eliminado: boligrafo
No existe: boligrafo
Productos restantes: 2
```

#### Por qué funciona

El valor total recorre los diccionarios internos y multiplica precio por stock. La comprensión filtra por el campo `stock` y `sorted()` ordena los nombres. La actualización accede en dos pasos y modifica solo el campo. El bucle de eliminación comprueba con `in` antes de usar `del`, por eso la segunda vuelta informa en lugar de fallar.

#### Conceptos utilizados

- Diccionario de diccionarios.
- `values()` e `items()`.
- Comprensión de listas con filtro.
- Acceso y actualización anidados.
- `in` y `del`.

#### Errores habituales

- Recorrer `inventario` directamente y recibir solo las claves.
- Intentar `inventario['regla']['stock'] -= 8` cuando se quería asignar `8`.
- Eliminar sin comprobar y provocar `KeyError` en la segunda vuelta.
- Calcular el total con el stock antiguo después de actualizarlo.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Escribe `biblioteca.py` con una lista de diccionarios de libros (`isbn`, `titulo`, `prestado`, `categorias`). Añade un libro, busca por ISBN, marca un préstamo, elimina otro y muestra las categorías únicas. Construye un índice `isbn → libro` para las búsquedas.

**Criterios de aceptación:** la búsqueda por ISBN no recorre la lista; el préstamo cambia solo el libro indicado; las categorías se muestran sin repetir; al eliminar se actualiza también el índice.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
libros = [
    {'isbn': '978-1', 'titulo': 'El Quijote', 'prestado': False, 'categorias': {'clasico'}},
    {'isbn': '978-2', 'titulo': 'Rayuela', 'prestado': False, 'categorias': {'novela', 'clasico'}},
]
por_isbn = {libro['isbn']: libro for libro in libros}

libros.append({
    'isbn': '978-3',
    'titulo': 'Cien años de soledad',
    'prestado': False,
    'categorias': {'novela'},
})
por_isbn = {libro['isbn']: libro for libro in libros}

libro = por_isbn.get('978-3')
if libro is None:
    print('Libro no encontrado')
else:
    libro['prestado'] = True
    print(f"Prestado: {libro['titulo']}")

eliminado = por_isbn.get('978-2')
if eliminado is None:
    print('Libro no encontrado')
else:
    libros.remove(eliminado)
    por_isbn = {libro['isbn']: libro for libro in libros}
    print(f"Eliminado: {eliminado['titulo']}")

categorias = {categoria for libro in libros for categoria in libro['categorias']}
print(sorted(categorias))
print(f'Libros: {len(libros)}')
```

Salida esperada:

```text
Prestado: Cien años de soledad
Eliminado: Rayuela
['clasico', 'novela']
Libros: 2
```

#### Por qué funciona

El índice `por_isbn` se construye a partir de la lista y apunta a los mismos diccionarios, así que marcar un préstamo actualiza el libro de la lista. Al añadir o eliminar, el índice se reconstruye para reflejar el cambio. La comprensión de conjuntos recorre libros y categorías para obtener las únicas. `get()` evita el `KeyError` cuando el ISBN no existe.

#### Conceptos utilizados

- Lista de diccionarios e índice con comprensión.
- Conjunto dentro de un diccionario.
- `get()` y comprobación de ausencia.
- `remove()` para eliminar un registro.
- Comprensión de conjuntos con dos `for`.

#### Errores habituales

- Olvidar reconstruir el índice después de añadir o eliminar y consultar datos obsoletos.
- Modificar una copia del diccionario en lugar del registro de la lista.
- Esperar que el conjunto de categorías conserve el orden de aparición.
- Eliminar por ISBN con `list.remove('978-2')`, que busca un texto donde hay diccionarios.

</details>

### Reto opcional

Escribe `pedidos_por_cliente.py` con una lista de pedidos (`cliente`, `productos`, `total`). Calcula el gasto total por cliente en un diccionario, obtén el conjunto de productos únicos y encuentra el cliente que más gastó.

**Datos:** Ana con `['pan', 'leche']` y `2.15`; Luis con `['café']` y `4.5`; Ana con `['fruta']` y `3.2`.

**Criterio de aceptación:** Ana gasta `5.35`, el conjunto de productos tiene cuatro elementos y el cliente con más gasto es Ana.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
pedidos = [
    {'cliente': 'Ana', 'productos': ['pan', 'leche'], 'total': 2.15},
    {'cliente': 'Luis', 'productos': ['café'], 'total': 4.5},
    {'cliente': 'Ana', 'productos': ['fruta'], 'total': 3.2},
]

gastos = {}
for pedido in pedidos:
    cliente = pedido['cliente']
    gastos[cliente] = gastos.get(cliente, 0) + pedido['total']

productos = {producto for pedido in pedidos for producto in pedido['productos']}

mayor = ''
maximo = -1
for cliente, total in gastos.items():
    if total > maximo:
        maximo = total
        mayor = cliente

print(f'Gastos: {gastos}')
print(f'Productos únicos: {len(productos)}')
print(f'Mayor gasto: {mayor} con {maximo:.2f}')
```

Salida esperada:

```text
Gastos: {'Ana': 5.35, 'Luis': 4.5}
Productos únicos: 4
Mayor gasto: Ana con 5.35
```

#### Por qué funciona

El diccionario `gastos` acumula por cliente con `get(cliente, 0)`, igual que un contador. La comprensión de conjuntos recorre los pedidos y sus productos, y elimina repeticiones. El máximo se busca con una comparación estricta, de modo que un empate conserva al primero.

#### Conceptos utilizados

- Diccionario como acumulador por clave.
- `get()` con valor por defecto.
- Conjunto con dos `for` anidados.
- Búsqueda del máximo con dos variables.

#### Errores habituales

- Sumar todos los totales en una sola variable y perder el detalle por cliente.
- Contar productos con `len(pedido['productos'])` y sumar duplicados.
- Inicializar `maximo` en `0` y fallar si todos los totales fueran negativos.

</details>

## Integración con el proyecto longitudinal

El gestor de tareas de la unidad se modela con tres estructuras que se complementan:

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
]
por_id = {tarea['id']: tarea for tarea in tareas}
```

- La **lista** conserva el orden de las tareas y permite recorrerlas para listarlas.
- Cada **diccionario** describe una tarea con campos con nombre y un `id` estable.
- El **índice** `por_id` permite buscar, editar o eliminar por identificador sin recorrer la lista.
- El **conjunto** de etiquetas evita duplicados y responde a la pertenencia.

Esa es la decisión de modelado que se aplicará en el mini-proyecto: la lista manda en el orden, el diccionario manda en los campos y el conjunto manda en las etiquetas. El índice se reconstruye cada vez que cambia la lista para no quedar desactualizado.

La deuda técnica que queda es la ausencia de funciones: las operaciones se repiten dentro del menú. La unidad siguiente, dedicada a funciones y diseño modular, extraerá cada operación a su propia función y eliminará esa duplicación.

## Resumen

Ideas clave:

- La estructura se elige por su contrato: orden, duplicados, acceso, mutabilidad y coste de las operaciones.
- La lista mantiene orden y duplicados; la tupla protege un registro fijo.
- El diccionario busca por clave y el conjunto garantiza unicidad.
- Comprobar pertenencia en un conjunto o diccionario es más directo que recorrer una lista.
- Las estructuras anidadas modelan registros, índices y agrupaciones.
- Un índice `{id: registro}` acelera la búsqueda sin perder el orden de la lista.

Comprueba que puedes:

- Justificar la elección de lista, tupla, diccionario o conjunto para un caso concreto.
- Recorrer y actualizar un diccionario de diccionarios.
- Construir un índice por identificador y mantenerlo sincronizado.
- Explicar por qué un conjunto no sirve cuando el orden es parte del problema.

## Mini-proyecto: primera versión del gestor de tareas

Crea `gestor.py` con la primera versión completa del gestor de tareas en consola, usando lista de diccionarios, un índice por `id` y conjuntos de etiquetas. Debe empezar con las tareas `Comprar leche` (etiqueta `casa`) y `Estudiar Python` (etiquetas `estudio` y `python`), y ofrecer un menú con estas opciones:

1. Añadir una tarea pidiendo título y etiquetas separadas por comas.
2. Listar todas las tareas con su estado y sus etiquetas ordenadas.
3. Buscar tareas por texto en el título, sin distinguir mayúsculas.
4. Editar el título de una tarea por `id`.
5. Marcar o desmarcar una tarea como hecha.
6. Añadir una etiqueta a una tarea.
7. Quitar una etiqueta de una tarea.
8. Eliminar una tarea por `id`.
9. Mostrar un resumen con total, hechas, pendientes y etiquetas únicas.
10. Salir con el centinela `fin`.

**Criterios de aceptación:**

- Los `id` son únicos y estables: al eliminar una tarea no se reutiliza su número.
- El título no puede quedar vacío y el `id` se valida con `isdigit()` antes de convertirlo.
- Buscar, editar, marcar, etiquetar y eliminar informan cuando el `id` o el texto no existen.
- Las etiquetas se guardan en minúsculas, sin espacios sobrantes y sin duplicados.
- El listado y el resumen no fallan con listas vacías.
- Las operaciones usan el índice `por_id` y la lista se mantiene sincronizada.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
]
siguiente_id = 3

opcion = ''
while opcion != 'fin':
    por_id = {tarea['id']: tarea for tarea in tareas}
    print('--- Gestor de tareas ---')
    print('1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar')
    print('6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir')
    opcion = input('Opción: ').strip().lower()

    if opcion == '1':
        titulo = input('Título: ').strip()
        texto_etiquetas = input('Etiquetas separadas por comas (opcional): ').strip()
        if titulo == '':
            print('El título no puede estar vacío.')
        else:
            etiquetas = set()
            if texto_etiquetas != '':
                for etiqueta in texto_etiquetas.split(','):
                    limpia = etiqueta.strip().lower()
                    if limpia != '':
                        etiquetas.add(limpia)
            tareas.append({
                'id': siguiente_id,
                'titulo': titulo,
                'hecha': False,
                'etiquetas': etiquetas,
            })
            print(f'Añadida con id {siguiente_id}: {titulo}')
            siguiente_id = siguiente_id + 1
    elif opcion == '2':
        if len(tareas) == 0:
            print('No hay tareas.')
        else:
            for tarea in tareas:
                estado = 'hecha' if tarea['hecha'] else 'pendiente'
                etiquetas = ', '.join(sorted(tarea['etiquetas']))
                if etiquetas == '':
                    etiquetas = 'sin etiquetas'
                print(f"{tarea['id']}. {tarea['titulo']} — {estado} [{etiquetas}]")
    elif opcion == '3':
        buscado = input('Texto a buscar: ').strip().lower()
        encontradas = [tarea for tarea in tareas if buscado in tarea['titulo'].lower()]
        if len(encontradas) == 0:
            print('Sin resultados.')
        else:
            for tarea in encontradas:
                print(f"{tarea['id']}. {tarea['titulo']}")
    elif opcion == '4' or opcion == '5' or opcion == '6' or opcion == '7' or opcion == '8':
        texto_id = input('Id de la tarea: ').strip()
        if not texto_id.isdigit():
            print('El id debe ser un número entero.')
            continue
        tarea = por_id.get(int(texto_id))
        if tarea is None:
            print('Tarea no encontrada.')
            continue

        if opcion == '4':
            nuevo = input('Nuevo título: ').strip()
            if nuevo == '':
                print('El título no puede estar vacío.')
            else:
                tarea['titulo'] = nuevo
                print('Título actualizado.')
        elif opcion == '5':
            tarea['hecha'] = not tarea['hecha']
            estado = 'hecha' if tarea['hecha'] else 'pendiente'
            print(f"Ahora está {estado}: {tarea['titulo']}")
        elif opcion == '6':
            etiqueta = input('Etiqueta: ').strip().lower()
            if etiqueta == '':
                print('La etiqueta no puede estar vacía.')
            else:
                tarea['etiquetas'].add(etiqueta)
                print(f"Añadida la etiqueta: {etiqueta}")
        elif opcion == '7':
            etiqueta = input('Etiqueta a quitar: ').strip().lower()
            if etiqueta in tarea['etiquetas']:
                tarea['etiquetas'].remove(etiqueta)
                print(f"Quitada la etiqueta: {etiqueta}")
            else:
                print('Esa etiqueta no está en la tarea.')
        elif opcion == '8':
            tareas.remove(tarea)
            print(f"Eliminada: {tarea['titulo']}")
    elif opcion == '9':
        hechas = len([tarea for tarea in tareas if tarea['hecha']])
        pendientes = len(tareas) - hechas
        etiquetas = {etiqueta for tarea in tareas for etiqueta in tarea['etiquetas']}
        print(f'Total: {len(tareas)} | Hechas: {hechas} | Pendientes: {pendientes}')
        print(f'Etiquetas: {sorted(etiquetas)}')
        titulos = [tarea['titulo'] for tarea in tareas if not tarea['hecha']]
        print(f'Pendientes: {titulos}')
    elif opcion == 'fin':
        print('Gestor cerrado.')
    else:
        print('Opción no válida.')
```

Diálogo de consola con las opciones `1`, `2`, `5`, `9` y `fin`:

```text
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: 1
Título: Pagar la luz
Etiquetas separadas por comas (opcional): casa, finanzas
Añadida con id 3: Pagar la luz
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: 2
1. Comprar leche — pendiente [casa]
2. Estudiar Python — hecha [estudio, python]
3. Pagar la luz — pendiente [casa, finanzas]
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: 5
Id de la tarea: 1
Ahora está hecha: Comprar leche
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: 9
Total: 3 | Hechas: 2 | Pendientes: 1
Etiquetas: ['casa', 'estudio', 'finanzas', 'python']
Pendientes: ['Pagar la luz']
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: fin
Gestor cerrado.
```

#### Por qué funciona

La lista conserva el orden y el índice `por_id` se reconstruye al inicio de cada vuelta, de modo que siempre refleja las altas y bajas. Las operaciones por `id` obtienen el diccionario del índice y lo modifican directamente; como es el mismo objeto que está en la lista, el cambio se conserva. Al eliminar, `tareas.remove(tarea)` quita ese registro y la siguiente vuelta reconstruye el índice sin él. Las etiquetas son conjuntos, así que añadir dos veces la misma no la duplica. Las comprensiones resumen el estado y los pendientes.

#### Conceptos utilizados

- Lista de diccionarios con identificadores estables.
- Índice `{id: tarea}` reconstruido tras cada cambio.
- Conjuntos de etiquetas y `sorted()` al mostrar.
- Comprensiones para buscar, resumir y filtrar.
- Validación con `strip()`, `lower()` e `isdigit()`.
- Menú con centinela y `continue` para volver al inicio.

#### Errores habituales

- Reconstruir el índice una sola vez y quedarse con datos obsoletos tras añadir o eliminar.
- Eliminar por posición calculada a mano en lugar de por el registro obtenido del índice.
- Reutilizar el `id` de una tarea eliminada y romper la estabilidad.
- Guardar etiquetas como texto y no poder comprobar pertenencia ni evitar duplicados.
- Olvidar `continue` tras un `id` inválido y seguir ejecutando la rama.
- Confundir el `id` mostrado con la posición de la lista: no tienen por qué coincidir.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `gestor.py`, añade `Pagar la luz` con las etiquetas `casa, finanzas`, marca `Comprar leche` y consulta el resumen.
2. Explica por qué se usa una lista de diccionarios en lugar de un diccionario de tareas y por qué las etiquetas son un conjunto.
3. Compara tu solución con la oculta y anota si el índice `por_id` o la sincronización tras eliminar te dieron problemas.

Criterios de revisión: modelo coherente, identificadores estables, operaciones completas, etiquetas sin duplicados y resumen correcto con listas vacías.

**Estado:** lección «Elegir una estructura», pendiente de autoevaluación. Bloque de colecciones completado; la siguiente unidad del índice es «Funciones y diseño modular».

## Recursos

- [Data Structures](https://docs.python.org/3/tutorial/datastructures.html): comparación oficial de listas, tuplas, conjuntos y diccionarios.
- [Built-in Types](https://docs.python.org/3/library/stdtypes.html): contrato de cada colección y operaciones disponibles.
- [Dictionaries](https://docs.python.org/3/tutorial/datastructures.html#dictionaries): acceso por clave y construcción de índices.

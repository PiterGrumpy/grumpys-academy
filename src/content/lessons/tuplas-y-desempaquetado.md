---
title: 'Tuplas y desempaquetado'
description: 'Tuplas inmutables, desempaquetado, retorno múltiple, recorrido de registros y tuplas dentro de listas.'
course: python
unit: 'Colecciones de datos'
order: 19
---

# Tuplas y desempaquetado

## Qué es una tupla

Una **tupla** es una colección ordenada e **inmutable**: una vez creada, no se pueden cambiar sus posiciones ni su longitud. Se escribe entre paréntesis, con los elementos separados por comas:

```python
persona = ('Ana', 25, 'Ventas')
print(persona)
print(len(persona))
print(type(persona))
```

Salida esperada:

```text
('Ana', 25, 'Ventas')
3
<class 'tuple'>
```

Los paréntesis pueden omitirse; lo que realmente crea la tupla son las comas:

```python
punto = 3, 5
print(punto)
print(type(punto))
```

Salida esperada:

```text
(3, 5)
<class 'tuple'>
```

Esa libertad tiene una trampa: para una tupla de **un solo elemento** hace falta una coma final. Sin ella, los paréntesis solo agrupan una expresión y el resultado es el valor normal:

```python
uno = (5,)
no_es_tupla = (5)
print(uno, type(uno))
print(no_es_tupla, type(no_es_tupla))
```

Salida esperada:

```text
(5,) <class 'tuple'>
5 <class 'int'>
```

La tupla vacía se escribe `()`.

Como en las listas y las cadenas, se puede acceder por índice, cortar y comprobar pertenencia:

```python
persona = ('Ana', 25, 'Ventas')

print(persona[0])
print(persona[-1])
print(persona[1:])
print('Ventas' in persona)
print(persona.count('Ana'))
print(persona.index(25))
```

Salida esperada:

```text
Ana
Ventas
(25, 'Ventas')
True
1
1
```

Los métodos disponibles son pocos precisamente porque la tupla no se modifica: `count()` e `index()` son los principales. No existen `append()`, `remove()` ni `sort()`.

## Inmutabilidad

Intentar cambiar una posición detiene el programa:

```python
persona = ('Ana', 25, 'Ventas')
persona[1] = 26
```

```text
TypeError: 'tuple' object does not support item assignment
```

La inmutabilidad tiene una consecuencia importante: si quieres «modificar» un dato, no cambias la tupla, sino que creas otra y la guardas en su lugar.

```python
persona = ('Ana', 25, 'Ventas')
persona_actualizada = (persona[0], 26, persona[2])
print(persona)
print(persona_actualizada)
```

Salida esperada:

```text
('Ana', 25, 'Ventas')
('Ana', 26, 'Ventas')
```

La primera tupla sigue intacta; la segunda es un objeto nuevo. Esa operación se volverá muy común cuando las tuplas estén dentro de una lista: se sustituye el elemento de la lista por una tupla nueva.

> **Advertencia:** la inmutabilidad es **superficial**. Si una tupla contiene una lista, esa lista interior sí se puede modificar:

```python
datos = ('Ana', [10, 20])
datos[1].append(30)
print(datos)
```

Salida esperada:

```text
('Ana', [10, 20, 30])
```

La tupla sigue apuntando a la misma lista; lo que cambió fue el contenido de esa lista. Por eso conviene no mezclar datos mutables dentro de tuplas que se quieran tratar como registros fijos.

¿Para qué sirve entonces una estructura que no se puede cambiar? Para representar **datos que forman una unidad y no deberían modificarse por partes**: unas coordenadas, una fecha, el resultado de una operación o una fila de un registro. Además, al ser inmutable, una tupla se puede usar como clave de diccionario, algo que se aprovechará en la lección siguiente.

## Desempaquetado

El **desempaquetado** consiste en repartir los elementos de una tupla entre varias variables en una sola asignación:

```python
persona = ('Ana', 25, 'Ventas')
nombre, edad, departamento = persona

print(nombre)
print(edad)
print(departamento)
```

Salida esperada:

```text
Ana
25
Ventas
```

El número de variables debe coincidir con el número de elementos. Si sobran o faltan, Python lo indica antes de continuar:

```python
persona = ('Ana', 25, 'Ventas')
nombre, edad = persona
```

```text
ValueError: too many values to unpack (expected 2)
```

El desempaquetado permite intercambiar dos variables sin una variable temporal:

```python
a = 1
b = 2
a, b = b, a
print(a, b)
```

Salida esperada:

```text
2 1
```

Si solo interesan algunas posiciones, se puede usar `_` como nombre para las que se ignoran. Es una convención: `_` es una variable válida, pero comunica que no se va a usar.

```python
persona = ('Ana', 25, 'Ventas')
nombre, _, departamento = persona
print(nombre)
print(departamento)
```

Salida esperada:

```text
Ana
Ventas
```

También existe el desempaquetado con asterisco, que recoge el resto en una lista:

```python
primero, *resto = [1, 2, 3, 4]
print(primero)
print(resto)
```

Salida esperada:

```text
1
[2, 3, 4]
```

`resto` es una lista, no una tupla, porque el asterisco siempre recoge los elementos sobrantes en una lista.

## Retorno múltiple con `divmod`

Algunas funciones de Python devuelven varios valores a la vez. `divmod()` calcula el cociente y el resto de una división entera y los entrega dentro de una tupla:

```python
resultado = divmod(17, 5)
print(resultado)

cociente, resto = divmod(17, 5)
print(f'Cociente: {cociente}')
print(f'Resto: {resto}')
```

Salida esperada:

```text
(3, 2)
Cociente: 3
Resto: 2
```

El mecanismo es sencillo: una función puede devolver un solo objeto, y ese objeto puede ser una tupla con varios valores. Cuando se estudien las funciones propias, se podrá escribir `return cociente, resto` y el comportamiento será el mismo. Por ahora basta con reconocer el patrón al leer la documentación.

## Tuplas en bucles

Una lista de tuplas es una forma natural de guardar **registros**: cada tupla agrupa los datos de una misma entidad.

```python
asistencia = [('Ana', '09:00'), ('Luis', '09:15'), ('Marta', '08:55')]

for nombre, hora in asistencia:
    print(f'{nombre} llegó a las {hora}')
```

Salida esperada:

```text
Ana llegó a las 09:00
Luis llegó a las 09:15
Marta llegó a las 08:55
```

En cada vuelta, el bucle toma una tupla y la desempaqueta en `nombre` y `hora`. Es equivalente a escribir `for registro in asistencia:` y después `nombre, hora = registro`, pero mucho más directo.

`zip()` combina dos secuencias en parejas y devuelve tuplas:

```python
nombres = ['Ana', 'Luis', 'Marta']
notas = [8, 6, 9]

for nombre, nota in zip(nombres, notas):
    print(f'{nombre}: {nota}')
```

Salida esperada:

```text
Ana: 8
Luis: 6
Marta: 9
```

`zip()` se detiene cuando se agota la secuencia más corta. Si las listas tienen longitudes distintas, las parejas sobrantes no se generan.

## Ejemplo guiado

**Problema:** registrar la hora de llegada de tres personas, corregir una hora y contar las tardanzas.

**Datos de entrada:** una lista de tuplas con el nombre y la hora en formato `HH:MM`. La hora límite es `09:10`.

**Estrategia:** añadir una tupla con `append()`, sustituir otra tupla completa por una versión corregida, recorrer desempaquetando y comparar las horas como texto.

```python
asistencia = [('Ana', '09:00'), ('Luis', '09:15')]
asistencia.append(('Marta', '08:55'))

nombre, hora = asistencia[1]
asistencia[1] = (nombre, '09:20')

tardanzas = 0
for nombre, hora in asistencia:
    estado = 'tarde' if hora > '09:10' else 'puntual'
    if estado == 'tarde':
        tardanzas = tardanzas + 1
    print(f'{nombre}: {hora} ({estado})')

print(f'Tardanzas: {tardanzas}')
```

Salida esperada:

```text
Ana: 09:00 (puntual)
Luis: 09:20 (tarde)
Marta: 08:55 (puntual)
Tardanzas: 1
```

**Lectura paso a paso:**

- La lista contiene tuplas, no cadenas sueltas. Cada tupla es un registro completo y no se puede modificar por dentro.
- Para corregir la hora de Luis se extrae la tupla, se desempaqueta y se crea una nueva con la hora cambiada. Después se asigna a la misma posición de la lista.
- `hora > '09:10'` compara texto. Funciona porque el formato `HH:MM` usa siempre dos dígitos y los caracteres se comparan en orden alfabético, que en este caso coincide con el orden temporal.
- El operador condicional `estado = 'tarde' if ... else 'puntual'` asigna uno de los dos textos según la comparación.

**Modificación propuesta:** cambia la hora límite a `09:30` y predice cuántas tardanzas quedan. Después añade una cuarta persona con `('Pedro', '09:05')`.

## Laboratorio práctico

**Objetivo:** recorrer una lista de tuplas y desempaquetar sus valores en el bucle.

**Archivo:** `tuplas.py` en tu carpeta de proyecto.

**Pasos:**

1. Crea el archivo con este contenido:

   ```python
   coordenadas = [(2, 3), (5, 1), (0, 4)]

   for x, y in coordenadas:
       print(f'({x}, {y})')

   suma_x = 0
   for x, _ in coordenadas:
       suma_x = suma_x + x

   print(f'Suma de X: {suma_x}')
   ```

2. Ejecuta el archivo y comprueba esta salida:

   ```text
   (2, 3)
   (5, 1)
   (0, 4)
   Suma de X: 7
   ```

3. Añade la tupla `(7, 2)` a la lista y vuelve a ejecutar. La suma debe pasar a `14`.

4. Cambia el bucle por `for x, y, z in coordenadas:` y observa el error. Después deshaz el cambio.

**Resultado esperado:** tres coordenadas, suma `7` y, tras añadir la cuarta, suma `14`.

**Errores previsibles y pistas:**

- Si aparece `ValueError: not enough values to unpack`, el número de variables del bucle no coincide con el de elementos de la tupla.
- Si al añadir `(7, 2)` se suma otra cosa, revisa que la tupla esté dentro de la lista y separada por una coma.
- Si `suma_x` vale `0`, comprueba que la actualización está dentro del bucle y usa `suma_x + x`.

## Errores frecuentes y depuración

| Síntoma                                                      | Causa probable                               | Cómo localizarlo y corregirlo                                         |
| ------------------------------------------------------------ | -------------------------------------------- | --------------------------------------------------------------------- |
| `TypeError: 'tuple' object does not support item assignment` | Se intenta cambiar una posición de la tupla  | Crea una tupla nueva y reasigna la variable o la posición de la lista |
| `ValueError: too many values to unpack`                      | Hay más elementos que variables              | Ajusta el número de variables o usa `*resto`                          |
| `ValueError: not enough values to unpack`                    | Hay menos elementos que variables            | Revisa la tupla o elimina una variable                                |
| Una «tupla» de un elemento se comporta como número           | Falta la coma final (`(5)` en vez de `(5,)`) | Añade la coma: `(5,)`                                                 |
| `AttributeError: 'tuple' object has no attribute 'append'`   | Se intenta usar un método de lista           | Las tuplas no se modifican: crea otra tupla o usa una lista           |
| Al recorrer una lista de tuplas se obtiene una tupla entera  | Falta desempaquetar en el `for`              | Escribe `for nombre, hora in lista:`                                  |
| Los datos de la tupla cambian sin reasignarla                | La tupla contiene una lista mutable          | Evita mezclar listas dentro de tuplas de registro                     |

> **Consejo:** cuando un `for` sobre tuplas falle por número de variables, imprime la primera tupla con `print(lista[0])` y cuenta sus elementos. El mensaje de error suele decir cuántos esperaba.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** una tupla es inmutable y ordenada; sus elementos se acceden por índice y se reparten con desempaquetado.
- **Convención aceptada:** usar tuplas para registros cortos y estables, y listas cuando la colección vaya a crecer o cambiar.
- **Preferencia de estilo:** desempaquetar en el `for` (`for nombre, hora in ...`) en lugar de acceder con índices dentro del bucle.
- **Decisión de contexto:** si un registro necesita cambios frecuentes en uno de sus campos, probablemente convenga un diccionario, que se estudia en la lección siguiente.

En un proyecto junior, la tupla comunica una intención: «estos valores van juntos y no deberían cambiar por separado». Esa intención vale más que una pequeña ganancia de rendimiento.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice la salida y explica qué representa cada línea:

```python
datos = ('Ana', 25, 'Ventas')
nombre, edad, _ = datos
print(nombre)
print(edad)
print(datos[1:])
print(len(datos))
```

**Criterios de aceptación:** cuatro líneas correctas y una frase sobre el papel de `_`.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```text
Ana
25
(25, 'Ventas')
3
```

#### Por qué funciona

El desempaquetado reparte los tres elementos entre `nombre`, `edad` y `_`. El guion bajo recibe `Ventas` y se usa por convención para indicar que ese valor no interesa. `datos[1:]` corta desde la posición `1` hasta el final y devuelve una tupla nueva, no una lista. `len()` cuenta los tres elementos originales.

#### Conceptos utilizados

- Creación de tuplas.
- Desempaquetado con `_`.
- Slicing de tuplas.
- `len()`.

#### Errores habituales

- Esperar `['Ventas']` del slicing: el corte de una tupla devuelve una tupla.
- Creer que `_` borra el valor; solo lo ignora a efectos de lectura.
- Pensar que `len(datos)` cambia porque el slicing devuelva dos elementos.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Escribe `horas.py` con `registros = [('Ana', 8), ('Luis', 6), ('Marta', 9)]`. Recorre la lista desempaquetando, muestra cada nombre con sus horas, calcula el total y la media con dos decimales.

**Criterios de aceptación:** se muestran las tres personas, `Total: 23` y `Media: 7.67`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
registros = [('Ana', 8), ('Luis', 6), ('Marta', 9)]

total = 0
for nombre, horas in registros:
    print(f'{nombre}: {horas} horas')
    total = total + horas

media = total / len(registros)
print(f'Total: {total}')
print(f'Media: {media:.2f}')
```

Salida esperada:

```text
Ana: 8 horas
Luis: 6 horas
Marta: 9 horas
Total: 23
Media: 7.67
```

#### Por qué funciona

Cada vuelta del `for` toma una tupla y la reparte entre `nombre` y `horas`; el acumulador `total` suma solo el segundo valor. Al terminar, `len(registros)` cuenta las tuplas y la media se calcula una sola vez. El formato `:.2f` redondea a dos decimales al mostrar, sin cambiar el valor guardado.

#### Conceptos utilizados

- Lista de tuplas.
- Desempaquetado en el `for`.
- Acumulador.
- Formato de números con f-strings.

#### Errores habituales

- Sumar `nombre` en lugar de `horas`.
- Dividir entre `3` escrito a mano en vez de `len(registros)`.
- Usar `:.2f` dentro de una variable en lugar de dentro del f-string.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Escribe `agenda_tuplas.py` con una lista de contactos `('nombre', 'teléfono')`. Debe pedir un nombre, buscarlo, mostrar su teléfono y permitir actualizarlo creando una tupla nueva. Si no existe, muestra `Contacto no encontrado`.

**Criterios de aceptación:** buscar `Luis` muestra su teléfono; actualizarlo cambia solo esa tupla y el resto de la agenda queda igual.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
contactos = [
    ('Ana', '600111222'),
    ('Luis', '600333444'),
    ('Marta', '600555666'),
]

buscado = input('Nombre: ').strip().lower()

indice = -1
for posicion, (nombre, _) in enumerate(contactos):
    if nombre.lower() == buscado:
        indice = posicion
        break

if indice == -1:
    print('Contacto no encontrado')
else:
    nombre, telefono = contactos[indice]
    print(f'{nombre}: {telefono}')
    nuevo = input('Nuevo teléfono (Enter para dejar el actual): ').strip()
    if nuevo != '':
        contactos[indice] = (nombre, nuevo)
        print(f'Actualizado: {contactos[indice]}')
```

Diálogo de consola:

```text
Nombre: Luis
Luis: 600333444
Nuevo teléfono (Enter para dejar el actual): 600999000
Actualizado: ('Luis', '600999000')
```

#### Por qué funciona

El bucle recorre las tuplas y las desempaqueta dentro del propio `enumerate()`. Se compara en minúsculas para aceptar variaciones de mayúsculas y se guarda la posición en `indice`; la bandera `-1` indica que no se encontró. Para actualizar no se modifica la tupla, porque no se puede: se crea `(nombre, nuevo)` y se asigna a la misma posición de la lista.

#### Conceptos utilizados

- Lista de tuplas.
- Desempaquetado anidado con `enumerate`.
- Búsqueda lineal con bandera.
- Sustitución de una tupla por otra.
- Normalización con `strip()` y `lower()`.

#### Errores habituales

- Escribir `contactos[indice][1] = nuevo`, que provoca `TypeError`.
- Comparar sin `lower()` y no encontrar `luis`.
- Guardar la tupla nueva con el teléfono antiguo.
- Recorrer con `for nombre in contactos` y comparar una tupla con un texto.

</details>

### Reto opcional

Escribe `emparejar.py` con `nombres = ['Ana', 'Luis', 'Marta']` y `notas = [8, 6, 9]`. Combina ambas listas con `zip()`, muestra cada pareja desempaquetada y encuentra la nota máxima y su nombre sin usar `max()`.

**Criterio de aceptación:** se muestran las tres parejas y `Mejor nota: Marta con 9`.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
nombres = ['Ana', 'Luis', 'Marta']
notas = [8, 6, 9]

mejor_nombre = ''
mejor_nota = -1

for nombre, nota in zip(nombres, notas):
    print(f'{nombre}: {nota}')
    if nota > mejor_nota:
        mejor_nota = nota
        mejor_nombre = nombre

print(f'Mejor nota: {mejor_nombre} con {mejor_nota}')
```

Salida esperada:

```text
Ana: 8
Luis: 6
Marta: 9
Mejor nota: Marta con 9
```

#### Por qué funciona

`zip()` genera tuplas `('Ana', 8)`, `('Luis', 6)` y `('Marta', 9)`, y el `for` las desempaqueta en cada vuelta. El máximo se busca con una comparación y se actualizan a la vez el nombre y la nota, de modo que al final ambos corresponden a la misma persona.

#### Conceptos utilizados

- `zip()` para combinar secuencias.
- Desempaquetado en el bucle.
- Búsqueda del máximo con dos variables asociadas.

#### Errores habituales

- Actualizar `mejor_nota` sin actualizar `mejor_nombre`, con lo que se pierde la relación.
- Inicializar `mejor_nota` en `0` si las notas pudieran ser negativas.
- Usar `zip` con listas de distinta longitud y esperar que se conserven todos los elementos.

</details>

## Integración con el proyecto longitudinal

Las dos listas paralelas de la lección anterior se sustituyen por **una lista de tuplas**: cada tarea reúne su título y su estado.

```python
tareas = [
    ('Comprar leche', False),
    ('Estudiar Python', False),
    ('Llamar a Ana', True),
]
```

Ventaja inmediata: ya no hay dos listas que puedan desincronizarse. El coste es que la tupla es inmutable, así que marcar una tarea exige sustituirla por una nueva:

```python
for posicion, (titulo, hecha) in enumerate(tareas, start=1):
    estado = 'hecha' if hecha else 'pendiente'
    print(f'{posicion}. {titulo} — {estado}')

numero = int(input('Número de tarea a marcar: ')) - 1
if 0 <= numero < len(tareas):
    titulo, hecha = tareas[numero]
    tareas[numero] = (titulo, not hecha)
```

Añadir una tarea es `tareas.append((titulo, False))`; eliminar, `tareas.pop(numero)`. La comprobación `0 <= numero < len(tareas)` evita un `IndexError` sin adelantar el tratamiento de excepciones.

Esta versión es más segura que las listas paralelas, pero el acceso por posición sigue siendo frágil: si el usuario borra una tarea, los números cambian. En la lección de diccionarios se dará a cada tarea una clave estable y se resolverá también esa limitación.

## Resumen

Ideas clave:

- Una tupla es una colección ordenada e inmutable; se crea con comas y, opcionalmente, paréntesis.
- Una tupla de un elemento necesita coma final: `(5,)`.
- No se puede asignar a una posición; para cambiarla se crea otra tupla.
- El desempaquetado reparte los elementos entre variables y exige que el número coincida.
- `zip()` y las listas de tuplas permiten recorrer registros con `for nombre, valor in ...`.
- `divmod()` muestra cómo una función puede devolver varios valores en una tupla.

Comprueba que puedes:

- Crear una tupla, acceder a sus elementos y explicar por qué no se puede modificar.
- Desempaquetar una tupla y detectar un desajuste de variables.
- Recorrer una lista de tuplas y actualizar un registro sustituyendo la tupla completa.
- Combinar dos listas con `zip()`.

## Mini-proyecto: préstamos de biblioteca

Crea `prestamos.py` para registrar préstamos con tuplas `(libro, persona, devuelto)`. Debe empezar con dos préstamos y ofrecer un menú con estas opciones:

1. Registrar un préstamo pidiendo libro y persona. No se admiten libros repetidos.
2. Listar todos los préstamos con su estado.
3. Buscar un préstamo por título y mostrar quién lo tiene.
4. Marcar un préstamo como devuelto, sustituyendo la tupla por una nueva.
5. Eliminar un préstamo.
6. Salir con el centinela `fin`.

**Criterios de aceptación:**

- El estado se muestra como `devuelto` o `en préstamo`.
- Marcar como devuelto no altera los demás registros.
- No se registran libros repetidos ni títulos vacíos.
- Al eliminar se usa la posición encontrada y se comprueba que el libro existe.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
prestamos = [
    ('Cien años de soledad', 'Ana', False),
    ('El Quijote', 'Luis', True),
]

opcion = ''
while opcion != 'fin':
    print('--- Préstamos ---')
    for posicion, (libro, persona, devuelto) in enumerate(prestamos, start=1):
        estado = 'devuelto' if devuelto else 'en préstamo'
        print(f'{posicion}. {libro} — {persona} ({estado})')
    print('1. Registrar | 2. Listar | 3. Buscar | 4. Devolver | 5. Eliminar | fin. Salir')
    opcion = input('Opción: ').strip().lower()

    if opcion == '1':
        libro = input('Libro: ').strip()
        persona = input('Persona: ').strip()
        if libro == '' or persona == '':
            print('El libro y la persona son obligatorios.')
        else:
            repetido = False
            for titulo, _, _ in prestamos:
                if titulo.lower() == libro.lower():
                    repetido = True
                    break
            if repetido:
                print('Ese libro ya está registrado.')
            else:
                prestamos.append((libro, persona, False))
                print(f'Registrado: {libro}')
    elif opcion == '2':
        for libro, persona, devuelto in prestamos:
            estado = 'devuelto' if devuelto else 'en préstamo'
            print(f'{libro}: {persona} ({estado})')
    elif opcion == '3':
        buscado = input('Libro a buscar: ').strip().lower()
        encontrado = False
        for libro, persona, devuelto in prestamos:
            if libro.lower() == buscado:
                print(f'{libro} está con {persona}.')
                encontrado = True
                break
        if not encontrado:
            print('Préstamo no encontrado.')
    elif opcion == '4':
        buscado = input('Libro a devolver: ').strip().lower()
        indice = -1
        for posicion, (libro, _, _) in enumerate(prestamos):
            if libro.lower() == buscado:
                indice = posicion
                break
        if indice == -1:
            print('Préstamo no encontrado.')
        else:
            libro, persona, _ = prestamos[indice]
            prestamos[indice] = (libro, persona, True)
            print(f'Devuelto: {libro}')
    elif opcion == '5':
        buscado = input('Libro a eliminar: ').strip().lower()
        indice = -1
        for posicion, (libro, _, _) in enumerate(prestamos):
            if libro.lower() == buscado:
                indice = posicion
                break
        if indice == -1:
            print('Préstamo no encontrado.')
        else:
            libro, _, _ = prestamos.pop(indice)
            print(f'Eliminado: {libro}')
    elif opcion == 'fin':
        print('Registro cerrado.')
    else:
        print('Opción no válida.')
```

Diálogo de consola con las opciones `3`, `4` y `fin`:

```text
--- Préstamos ---
1. Cien años de soledad — Ana (en préstamo)
2. El Quijote — Luis (devuelto)
1. Registrar | 2. Listar | 3. Buscar | 4. Devolver | 5. Eliminar | fin. Salir
Opción: 3
Libro a buscar: el quijote
El Quijote está con Luis.
--- Préstamos ---
1. Cien años de soledad — Ana (en préstamo)
2. El Quijote — Luis (devuelto)
1. Registrar | 2. Listar | 3. Buscar | 4. Devolver | 5. Eliminar | fin. Salir
Opción: 4
Libro a devolver: el quijote
Devuelto: El Quijote
--- Préstamos ---
1. Cien años de soledad — Ana (en préstamo)
2. El Quijote — Luis (devuelto)
1. Registrar | 2. Listar | 3. Buscar | 4. Devolver | 5. Eliminar | fin. Salir
Opción: fin
Registro cerrado.
```

#### Por qué funciona

Cada préstamo es una tupla inmutable dentro de una lista mutable. Para cambiar el estado se extrae la tupla, se crea otra con el tercer valor a `True` y se asigna a la misma posición. La búsqueda compara el título en minúsculas y usa una bandera `indice = -1` para distinguir «no encontrado» de la posición `0`, que es válida. Antes de registrar, un bucle comprueba que ningún título coincida sin distinguir mayúsculas.

#### Conceptos utilizados

- Lista de tuplas como colección de registros.
- Desempaquetado en bucles, en `enumerate()` y en expresiones generadoras dentro de `any()`.
- Inmutabilidad y sustitución de tuplas.
- Búsqueda lineal con bandera.
- `append()` y `pop()`.

#### Errores habituales

- Intentar `prestamos[indice][2] = True`: la tupla no admite asignación.
- Usar `prestamos.index(libro)` con una cadena: `index()` compara tuplas completas, no títulos.
- Confundir la posición mostrada (empieza en 1) con el índice de la lista (empieza en 0).
- No normalizar la búsqueda y no encontrar un título escrito con otras mayúsculas.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `prestamos.py`, busca `El Quijote`, intenta devolverlo y comprueba que el estado cambia solo en ese registro.
2. Explica por qué una tupla no permite `prestamos[0][2] = True` y cómo se resuelve con una tupla nueva.
3. Compara tu solución con la oculta y anota si el desempaquetado en `for` o la sustitución de tuplas te resultaron confusos.

Criterios de revisión: tuplas usadas para registros, desempaquetado correcto, actualización por sustitución y búsquedas que informan cuando no encuentran nada.

**Estado:** lección «Tuplas y desempaquetado», pendiente de autoevaluación. Siguiente lección: «Diccionarios».

## Recursos

- [Tuples and Sequences](https://docs.python.org/3/tutorial/datastructures.html#tuples-and-sequences): presentación oficial de las tuplas y el desempaquetado.
- [Tuples](https://docs.python.org/3/reference/datamodel.html#tuples): comportamiento y operaciones garantizadas por el lenguaje.
- [Looping Techniques](https://docs.python.org/3/tutorial/datastructures.html#looping-techniques): ejemplos de `enumerate()` y `zip()` para recorrer colecciones.

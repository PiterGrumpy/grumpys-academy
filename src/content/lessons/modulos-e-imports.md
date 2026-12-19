---
title: 'Módulos e imports'
description: 'Crear módulos propios, importarlos con import y from, usar alias, entender if __name__ == "__main__" y evitar errores de importación.'
course: python
unit: 'Funciones y diseño modular'
order: 29
---

# Módulos e imports

## Un archivo es un módulo

Cuando un programa crece, tener todas las funciones en un solo archivo se vuelve difícil de leer y de mantener. Python permite dividir el código en **módulos**: cada archivo `.py` es un módulo, y su nombre (sin la extensión) es el nombre con el que se puede importar desde otros archivos.

En la carpeta `python-curso` crea dos archivos: `saludos.py` y `programa.py`. El primero será un módulo reutilizable:

```python
def saludar(nombre):
    return f'Hola, {nombre}!'


print('Módulo saludos cargado')


if __name__ == '__main__':
    print(saludar('Ana'))
```

El segundo archivo importa el primero:

```python
import saludos

print('Esto es otro programa')
print(saludos.saludar('Luis'))
```

Si ejecutas `saludos.py` directamente desde la carpeta `python-curso`, obtienes:

```text
Módulo saludos cargado
Hola, Ana!
```

Si ejecutas `programa.py`, obtienes:

```text
Módulo saludos cargado
Esto es otro programa
Hola, Luis!
```

Observa qué ha pasado. Al ejecutar `programa.py`, Python encontró el archivo `saludos.py` en la misma carpeta, lo ejecutó para crear el módulo y después siguió con el código de `programa.py`. Por eso aparece primero `Módulo saludos cargado`: es código que está en el **nivel superior** del módulo, fuera de cualquier función, y se ejecuta al cargarlo. En cambio, `Hola, Ana!` no aparece al importar, porque está dentro del bloque `if __name__ == '__main__':`, que solo se cumple cuando `saludos.py` se ejecuta directamente.

Para usar una función de un módulo importado con `import`, escribe el nombre del módulo, un punto y el nombre de la función: `saludos.saludar('Luis')`. El módulo funciona como un espacio de nombres propio y así queda claro de dónde sale cada nombre.

## El bloque `if __name__ == '__main__':`

Cada módulo tiene una variable especial llamada `__name__`. Python le asigna un valor distinto según cómo se ejecute el archivo:

- Si el archivo se ejecuta directamente (por ejemplo, `python saludos.py`), `__name__` vale `'__main__'`.
- Si el archivo se importa desde otro (por ejemplo, `import saludos`), `__name__` vale el nombre del módulo: `'saludos'`.

Por eso el bloque `if __name__ == '__main__':` solo se ejecuta cuando el archivo es el programa principal. Es la forma estándar de que un módulo pueda ser a la vez una biblioteca reutilizable y un script ejecutable con una demostración o una prueba rápida.

```python
print('__name__ vale:', __name__)
```

Si guardas ese código en `nombre_modulo.py` y lo ejecutas directamente, verás `__name__ vale: __main__`. Si lo importas desde otro archivo, verás `__name__ vale: nombre_modulo`.

El bloque debe ir al final del archivo, después de definir las funciones que va a llamar. Si escribes `iniciar()` antes de definir `iniciar`, cuando se cumpla `__name__ == '__main__'` la función todavía no existirá y aparecerá un `NameError`.

## Importar nombres concretos y usar alias

`import modulo` importa el módulo completo y se accede a sus nombres con `modulo.nombre`. También puedes importar nombres concretos con `from modulo import nombre`:

```python
from saludos import saludar

print(saludar('Luis'))
```

Salida esperada:

```text
Módulo saludos cargado
Hola, Luis!
```

Fíjate en que `Módulo saludos cargado` vuelve a aparecer: al importar el módulo, su código de nivel superior se ejecuta. Si en el mismo programa haces dos importaciones del mismo módulo, Python no lo carga dos veces: lo guarda en memoria y reutiliza el ya cargado. Puedes comprobarlo con este archivo:

```python
import saludos
import saludos as s
from saludos import saludar

print(saludar('Marta'))
print(s.saludar('Eva'))
```

Salida esperada:

```text
Módulo saludos cargado
Hola, Marta!
Hola, Eva!
```

`Módulo saludos cargado` aparece una sola vez aunque hay tres sentencias de importación. La primera carga el módulo; las otras dos encuentran el módulo ya cargado y toman de él lo que necesitan.

Hay varias formas de importar y cada una tiene su uso:

| Forma                                                   | Cómo se llama después           | Cuándo resulta útil                                                         |
| ------------------------------------------------------- | ------------------------------- | --------------------------------------------------------------------------- |
| `import utilidades_texto`                               | `utilidades_texto.limpiar(...)` | Deja claro de qué módulo viene cada función; evita choques de nombres       |
| `import utilidades_texto as ut`                         | `ut.limpiar(...)`               | Alias para un nombre de módulo largo o para acortar una referencia repetida |
| `from utilidades_texto import limpiar`                  | `limpiar(...)`                  | Importa solo lo necesario y hace más corta la llamada                       |
| `from utilidades_texto import limpiar as limpiar_texto` | `limpiar_texto(...)`            | Alias para evitar que el nombre coincida con una variable o función local   |
| `from utilidades_texto import *`                        | todos los nombres públicos      | Evítalo: oculta de dónde viene cada nombre y puede pisar variables          |

Veamos dos alias con el módulo `saludos` en un archivo nuevo, `alias.py`:

```python
import saludos as s
from saludos import saludar as saludar_formal

print(s.saludar('Ana'))
print(saludar_formal('Luis'))
```

Salida esperada:

```text
Módulo saludos cargado
Hola, Ana!
Hola, Luis!
```

`import saludos as s` importa el módulo y lo guarda en el nombre corto `s`; `from saludos import saludar as saludar_formal` importa la función y la guarda en `saludar_formal`. El alias con `as` es útil cuando el nombre original es largo o cuando quieres evitar que choque con una variable o función local. Si no hay conflicto, prescinde de él: `from saludos import saludar` es más directo.

Por convención, los `import` se escriben al principio del archivo, antes de las funciones que los usan. Si importas varios módulos, escribe una sentencia por línea; cuando mezcles módulos de la biblioteca estándar con módulos propios, agrupa primero los de la biblioteca estándar y, separados por una línea en blanco, los propios.

> **Consejo:** cuando dudes entre `import modulo` y `from modulo import nombre`, usa `import modulo` si desde ese archivo vas a utilizar varias funciones del módulo o si un nombre puede colisionar; reserva `from modulo import nombre` para nombres concretos que se usan muchas veces y no se confunden con nada local.

## Cómo encuentra Python los módulos

Cuando ejecutas `python programa.py` desde la carpeta que contiene el archivo, Python puede importar cualquier `.py` que esté en esa misma carpeta. Esa es la estructura de tu proyecto hasta ahora:

```text
python-curso/
├── calculadora.py
├── mi_modulo.py
├── saludos.py
├── programa.py
├── tareas.py
└── gestor.py
```

Los archivos que no son módulos, como una carpeta de datos o una nota de texto, no se importan. Un módulo propio debe:

- Tener extensión `.py`.
- Tener un nombre válido: minúsculas, sin espacios, sin tildes ni signos, usando guiones bajos si hace falta (`utilidades_texto.py`, no `Utilidades Texto.py`).
- Estar en la misma carpeta que el archivo que lo importa o en una carpeta que forme parte de un paquete (lo verás en la lección siguiente).
- No llamarse igual que un módulo de la biblioteca estándar (`math.py`, `random.py`, `string.py`). Si creas un archivo `random.py` en tu carpeta, cuando otro archivo haga `import random` Python encontrará tu archivo primero y la biblioteca estándar quedará tapada.

En sistemas como Linux los nombres de archivo distinguen mayúsculas de minúsculas. Aunque en Windows `import Tareas` pueda encontrar `tareas.py`, en Linux fallaría. Usa siempre el nombre del archivo tal como lo creaste, en minúsculas.

Para importar un módulo no hace falta `__init__.py`; basta con que el `.py` esté en la carpeta correcta. El archivo `__init__.py` aparece cuando conviertes la carpeta en un paquete, y lo verás en la lección «Paquetes y organización».

## Errores de importación frecuentes

Cuando un import falla, Python suele decir bastante bien qué pasó. Estos son los casos más habituales:

**1. El módulo no existe o no está en la carpeta de búsqueda.**

```python
import modulo_inexistente
```

El error termina así:

```text
ModuleNotFoundError: No module named 'modulo_inexistente'
```

Comprueba el nombre del archivo, que esté en la misma carpeta que el script y que lo estés ejecutando desde la ubicación esperada. Un error de una letra en el nombre del módulo también produce este error.

**2. El módulo existe, pero el nombre no está dentro de él.**

```python
from gestor import borrar_tarea
```

El error principal es:

```text
ImportError: cannot import name 'borrar_tarea' from 'gestor'
```

En Python 3.14 el mensaje completo añade la ruta del archivo y, si hay un nombre parecido, una sugerencia como `Did you mean: 'crear_tarea'?`. Revisa que la función esté escrita exactamente igual en el módulo y que se haya definido antes de terminar el archivo.

**3. Se importa el módulo, pero se accede a un nombre que no existe.**

```python
import gestor

print(gestor.borrar_tarea)
```

El error principal es:

```text
AttributeError: module 'gestor' has no attribute 'borrar_tarea'
```

En Python 3.14 también puede añadir una sugerencia con el nombre más parecido. Con `import modulo`, solo existe lo que está definido en el nivel superior del módulo: funciones, constantes, clases o variables. Si la función está en otro archivo, hay que importar ese otro archivo.

**4. Un archivo propio tapa un módulo de la biblioteca estándar.**

Si creas un archivo llamado `random.py` en la misma carpeta y después ejecutas `import random; random.choice([1, 2, 3])`, Python carga tu archivo y el módulo real nunca se importa. El error principal es:

```text
AttributeError: module 'random' has no attribute 'choice'
```

En Python 3.14 el mensaje añade una indicación para renombrar tu archivo. La solución es nunca llamar a un módulo propio como un módulo de la biblioteca estándar; si ya existe, renómbralo (por ejemplo, `mi_random.py` o `sorteo.py`).

**5. Importaciones circulares.**

Una importación circular ocurre cuando el módulo `a.py` importa `b.py` y `b.py` importa `a.py`. Al cargarse a la vez, uno de los dos puede encontrarse a medio inicializar y fallar con `ImportError` o `AttributeError` al intentar usar un nombre que todavía no se ha definido. La solución no es desordenar los imports, sino separar las responsabilidades: si dos módulos se necesitan mutuamente, mueve lo compartido a un tercer módulo o decide una dirección única de dependencia. En la lección siguiente verás cómo organizar `almacenamiento`, `logica` e `interfaz` para que las dependencias vayan en un solo sentido.

**6. El módulo tiene código que falla o que imprime al importarse.**

Si `saludos.py` tiene un `print` en el nivel superior, ese texto aparecerá cada vez que otro módulo lo importe. Peor aún, si ese código lee un archivo o pide datos por consola, importar el módulo tendrá efectos inesperados. Por eso los módulos de funciones deben limitarse a definir funciones y constantes, y el código ejecutable debe ir dentro de `if __name__ == '__main__':` o en el archivo principal.

## Ejemplo guiado

**Problema:** divide un pequeño programa de análisis de texto en dos módulos: uno con funciones reutilizables y otro que las use para generar un informe. El módulo de utilidades debe poder probarse por separado sin ejecutar el informe al importarlo.

**Archivo 1: `utilidades_texto.py`**

```python
def limpiar(texto):
    return ' '.join(texto.strip().split())


def contar_palabras(texto):
    return len(limpiar(texto).split())


def formatear_lista(elementos, separador=', '):
    if len(elementos) == 0:
        return 'ninguno'
    return separador.join(sorted(elementos))


if __name__ == '__main__':
    print(formatear_lista(['modulos', 'python']))
```

**Archivo 2: `informe.py`**

```python
import utilidades_texto


def resumen(frase):
    limpia = utilidades_texto.limpiar(frase)
    total = utilidades_texto.contar_palabras(frase)
    return f'{total} palabras: {limpia}'


if __name__ == '__main__':
    print(resumen('  Hola   mundo  '))
```

**Ejecución:**

- `python utilidades_texto.py` desde `python-curso` muestra `modulos, python`: está dentro del bloque `__main__` y no afecta a quien importe el módulo.
- `python informe.py` muestra:

```text
2 palabras: Hola mundo
```

**Lectura paso a paso:**

- `utilidades_texto.py` solo define funciones en su nivel superior. Las funciones no imprimen ni leen datos: reciben parámetros y devuelven valores.
- El bloque `if __name__ == '__main__':` permite ejecutar el módulo directamente como prueba rápida. Cuando `informe.py` lo importa, el bloque no se ejecuta.
- `informe.py` escribe `import utilidades_texto` y llama a sus funciones con el prefijo del módulo: `utilidades_texto.limpiar(frase)`. Así se ve a simple vista de dónde sale cada operación.
- `informe.py` también tiene su propio bloque `__main__` para que su función `resumen` pueda importarse desde otro archivo sin imprimir nada.
- `resumen` reutiliza `limpiar` y `contar_palabras`; no repite la lógica de espacios ni de recuento.

**Alternativa con `from`:** podrías escribir `informe_corto.py` así:

```python
from utilidades_texto import contar_palabras, limpiar


def resumen(frase):
    return f'{contar_palabras(frase)} palabras: {limpiar(frase)}'


if __name__ == '__main__':
    print(resumen('  Hola   mundo  '))
```

El resultado es el mismo. La diferencia es de estilo: con `import utilidades_texto` sabes siempre que `limpiar` viene del módulo de utilidades; con `from ... import ...` la llamada es más corta, pero si el archivo crece y hay muchos nombres importados puede costar más ver cuál viene de cada sitio.

**Alias con el módulo de utilidades:** crea también `alias.py` en la misma carpeta:

```python
import utilidades_texto as ut
from utilidades_texto import limpiar as limpiar_texto
from utilidades_texto import formatear_lista

print(ut.contar_palabras('uno  dos   tres'))
print(limpiar_texto('   hola   mundo   '))
print(formatear_lista(['b', 'a', 'c'], separador=' | '))
```

Salida esperada:

```text
3
hola mundo
a | b | c
```

Aquí `ut` es un alias del módulo `utilidades_texto`, `limpiar_texto` es un alias de la función `limpiar` y `formatear_lista` se importa con su nombre original. Los tres archivos pueden convivir en `python-curso` sin pisarse.

**Modificación propuesta:** añade a `utilidades_texto.py` la función `primera_palabra(texto)` y úsala desde `informe.py` sin tocar las demás. Después crea `otro_informe.py` con `from utilidades_texto import limpiar` y comprueba que puedes usar `limpiar` sin escribir el nombre del módulo. El módulo de utilidades no debe cambiar por culpa de quién lo importe.

## Laboratorio práctico

**Objetivo:** crear un módulo con funciones y un bloque de prueba, importarlo de tres formas distintas y comprobar que el bloque de prueba no se ejecuta al importar.

**Archivos:** `mi_modulo.py` y `uso_modulo.py` en tu carpeta `python-curso`.

**Pasos:**

1. Crea `mi_modulo.py` con dos funciones y un bloque de prueba:

   ```python
   def saludar(nombre, idioma='es'):
       if idioma == 'en':
           return f'Hello, {nombre}!'
       return f'Hola, {nombre}!'


   def despedir(nombre, idioma='es'):
       if idioma == 'en':
           return f'Bye, {nombre}!'
       return f'Adiós, {nombre}!'


   if __name__ == '__main__':
       print(saludar('Mundo'))
       print(despedir('Mundo', 'en'))
   ```

   Ejecuta `python mi_modulo.py` y comprueba la salida:

   ```text
   Hola, Mundo!
   Bye, Mundo!
   ```

2. Crea `uso_modulo.py` que importe el módulo completo, una función concreta y una función con alias:

   ```python
   import mi_modulo
   from mi_modulo import saludar
   from mi_modulo import despedir as decir_adios

   print(mi_modulo.saludar('Ana'))
   print(saludar('Luis', 'en'))
   print(decir_adios('Marta'))
   ```

   Ejecuta `python uso_modulo.py`. La salida debe ser:

   ```text
   Hola, Ana!
   Hello, Luis!
   Adiós, Marta!
   ```

   Observa que las dos líneas de prueba de `mi_modulo.py` no aparecen: el bloque `if __name__ == '__main__':` no se ejecuta al importar.

3. Comprueba qué ocurre sin el bloque protector. Quita temporalmente `if __name__ == '__main__':` y deja las dos llamadas a `print` sin sangría al final de `mi_modulo.py`. Vuelve a ejecutar `python uso_modulo.py`: ahora verás `Hola, Mundo!` y `Bye, Mundo!` antes de tus tres líneas, porque el código de nivel superior del módulo se ejecuta al importarlo. Vuelve a colocar el bloque `if __name__ == '__main__':` con sus dos `print` sangrados.

4. Añade `import mi_modulo as mm` junto a los demás imports de `uso_modulo.py` y, al final del archivo, esta llamada con alias de módulo:

   ```python
   print(mm.despedir('Eva', 'en'))
   ```

   Salida esperada al ejecutar `python uso_modulo.py`:

   ```text
   Hola, Ana!
   Hello, Luis!
   Adiós, Marta!
   Bye, Eva!
   ```

**Resultado esperado:** sabes crear un módulo, importarlo con `import`, `from ... import` y alias, y evitar que el código de prueba se ejecute al importarlo.

**Errores previsibles y pistas:**

- Si aparece `ModuleNotFoundError: No module named 'mi_modulo'`, revisa que los dos archivos están en la misma carpeta y que ejecutas el comando desde `python-curso`, no desde otra carpeta.
- Si `mi_modulo.py` imprime sus líneas de prueba al importarlo, el bloque `if __name__ == '__main__':` está mal escrito o las llamadas no están sangradas dentro de él.
- Si `from mi_modulo import despedir as decir_adios` da `ImportError`, comprueba que el nombre original es `despedir` y está bien escrito en `mi_modulo.py`.
- Si escribes `mi_modulo.saludir` desde fuera del módulo, debes usar el nombre completo `mi_modulo.saludar`; el módulo no cambia los nombres de sus funciones.

## Errores frecuentes y depuración

| Síntoma                                                                         | Causa probable                                                                                   | Cómo localizarlo y corregirlo                                                                                                    |
| ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `ModuleNotFoundError: No module named '...'`                                    | El archivo no existe, está en otra carpeta o el nombre está mal escrito                          | Revisa nombre, extensión `.py`, ubicación y carpeta desde la que ejecutas; recuerda que distingue mayúsculas en Linux            |
| `ImportError: cannot import name '...' from '...'`                              | El nombre importado no está definido en el módulo o tiene otro nombre                            | Abre el módulo, revisa la ortografía y confirma que la función se define en el nivel superior; mira la sugerencia de Python 3.14 |
| `AttributeError: module '...' has no attribute '...'`                           | Se usa `modulo.algo` que no existe, o tu archivo propio tapa un módulo de la biblioteca estándar | Comprueba que el nombre existe; renombra tu archivo si se llama `random.py`, `math.py`, `string.py`, etc.                        |
| `NameError: name '...' is not defined` al llamar a una función importada        | Se usó la función sin importarla o solo se importó el módulo sin prefijo                         | Usa `modulo.funcion(...)` tras `import modulo`, o importa el nombre con `from modulo import funcion`                             |
| Un `print` aparece al importar un módulo                                        | El `print` está en el nivel superior, fuera de funciones y fuera del bloque `__main__`           | Mueve las pruebas y la ejecución al bloque `if __name__ == '__main__':`                                                          |
| `ImportError` o `AttributeError` al cargar dos módulos que se importan entre sí | Importación circular: `a` importa `b` y `b` importa `a`                                          | Evita la dependencia en bucle: extrae lo común a otro módulo o unifica la dirección de las dependencias                          |
| Un módulo se ejecuta dos veces y parece que duplica efectos                     | No es una importación doble: el módulo se carga una vez y su estado se comparte                  | Revisa que no estés ejecutando el archivo dos veces ni lanzando procesos nuevos; guarda el estado en una sola estructura         |
| `NameError` en la línea del bloque `__main__`                                   | El bloque está antes de la definición de la función que llama                                    | Coloca `if __name__ == '__main__':` al final del archivo, después de todas las definiciones                                      |
| El programa funciona en Windows pero falla en Linux por el nombre de un import  | Los nombres de archivo distinguen mayúsculas en Linux                                            | Usa siempre minúsculas y el nombre exacto del archivo en todos los imports                                                       |
| `from modulo import *` pisa una variable local y cuesta encontrar el fallo      | El asterisco importa todos los nombres públicos y mezcla espacios de nombres                     | Elimina el asterisco e importa solo lo necesario o usa `import modulo`                                                           |

> **Advertencia:** importar un módulo ejecuta su código de nivel superior. Si un módulo de funciones tiene un `print`, una lectura de datos o un bucle de menú fuera de una función y del bloque `__main__`, ese código se ejecutará cada vez que otro archivo lo importe. Mantén los módulos de lógica limpios: solo definiciones y constantes.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** cada archivo `.py` es un módulo. `import modulo` carga el módulo una sola vez y crea un espacio de nombres; `from modulo import nombre` trae un nombre concreto; `as` crea un alias. `__name__` vale `'__main__'` si el archivo se ejecuta directamente y el nombre del módulo si se importa.
- **Convención aceptada:** nombres de módulo cortos, en minúsculas y con guiones bajos si son necesarios (`utilidades_texto.py`). Los imports van al principio del archivo, una sentencia por línea, agrupados por procedencia; evita `from modulo import *`. PEP 8 recomienda no usar nombres iguales a los de la biblioteca estándar.
- **Preferencia de estilo:** un módulo debe agrupar funciones y constantes con una responsabilidad coherente: por ejemplo, todo lo relacionado con tareas en `tareas.py` y la interacción con el usuario en `gestor.py`. El código que se ejecuta al lanzar el programa va en el bloque `__main__` del archivo principal. Si un módulo solo define funciones, no necesita `__main__`; si incluye una demostración o una prueba, colócala dentro para que no se ejecute al importarlo.
- **Decisión de contexto:** en proyectos pequeños, dos o tres módulos claros son suficientes; no hace falta crear un archivo por función. Al crecer, la regla útil es que las dependencias vayan en un solo sentido: un módulo de nivel superior puede importar a uno inferior, pero al revés no, para evitar ciclos. Si dudas de si dos funciones van juntas, pregunta si cambian por el mismo motivo y se usan juntas: si la respuesta es sí, probablemente pertenecen al mismo módulo.

> **Consejo:** antes de añadir un `if __name__ == '__main__':`, pregúntate si el archivo es una biblioteca, un programa ejecutable o las dos cosas. Un módulo de funciones bien diseñado no imprime nada al importarse ni pide datos al cargarse.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución. Los archivos de cada ejercicio se crean en la carpeta `python-curso` y se ejecutan desde ella.

### Ejercicio 1. Nivel 1 — Comprensión

En una carpeta hay dos archivos. `herramientas.py` contiene:

```python
def doblar(numero):
    return numero * 2


print('Cargando herramientas...')


if __name__ == '__main__':
    print(doblar(10))
```

Y `programa.py` contiene:

```python
import herramientas
from herramientas import doblar

print(herramientas.doblar(3))
print(doblar(4))
```

Responde:

1. ¿Qué imprime `python herramientas.py`?
2. ¿Qué imprime `python programa.py`?
3. ¿Por qué `Cargando herramientas...` no aparece dos veces en `programa.py` aunque haya dos sentencias de importación?
4. ¿Qué pasaría si en `programa.py` solo se llamara a `doblar(4)` sin importarlo con `from herramientas import doblar`?

**Criterios de aceptación:** las dos salidas exactas, la explicación de la carga única del módulo y la identificación de que faltaría la importación del nombre (o habría que usar `herramientas.doblar(4)`).

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

1. `python herramientas.py` imprime:

   ```text
   Cargando herramientas...
   20
   ```

   El primer `print` está en el nivel superior y se ejecuta siempre que se carga el módulo. El segundo está dentro del bloque `__main__`, que se cumple porque el archivo se ejecuta directamente; `doblar(10)` devuelve `20`.

2. `python programa.py` imprime:

   ```text
   Cargando herramientas...
   6
   8
   ```

   Al llegar a `import herramientas`, Python carga el módulo: se ejecuta el `print` del nivel superior, pero el bloque `__main__` no, porque `__name__` vale `'herramientas'`. Después se imprimen `herramientas.doblar(3)` (`6`) y `doblar(4)` (`8`).

3. `Cargando herramientas...` aparece una sola vez porque el módulo se carga una vez y queda guardado en memoria. La segunda sentencia, `from herramientas import doblar`, encuentra el módulo ya cargado y solo toma el nombre `doblar`; no vuelve a ejecutar el archivo.

4. Sin importar `doblar`, una llamada `doblar(4)` aislada produciría `NameError: name 'doblar' is not defined`. Para usar un nombre importado con `from` debe haberse importado antes; si solo se importó el módulo con `import herramientas`, hay que llamar a `herramientas.doblar(4)`.

#### Por qué funciona

Importar un módulo ejecuta su código de nivel superior una sola vez y guarda el resultado en la caché de módulos de Python. El bloque `if __name__ == '__main__':` separa el comportamiento como programa principal del comportamiento como biblioteca: por eso `herramientas.py` muestra `20` al ejecutarse directo y `programa.py` no muestra `20` al importarlo.

#### Conceptos utilizados

- Módulos propios y sentencias `import` / `from ... import ...`.
- Ejecución única del módulo al importarlo.
- Variable `__name__` y bloque `if __name__ == '__main__':`.
- Espacio de nombres del módulo frente al nombre importado.

#### Errores habituales

- Pensar que `from herramientas import doblar` ejecuta otra vez el módulo y esperar dos veces `Cargando herramientas...`.
- Creer que el bloque `__main__` también se ejecuta al importar y esperar `20` en `programa.py`.
- Olvidar que dentro de `programa.py` el nombre corto `doblar` solo existe si se importó con `from`; con `import herramientas` hay que escribir `herramientas.doblar`.
- Colocar el `print` de nivel superior dentro de la función `doblar`: ya no se ejecutaría al importar, y el ejemplo cambiaría de comportamiento.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea en `python-curso` dos archivos:

1. `temperaturas.py` con:
   - `celsius_a_fahrenheit(grados_c)`: devuelve `grados_c * 9 / 5 + 32`.
   - `fahrenheit_a_celsius(grados_f)`: devuelve `(grados_f - 32) * 5 / 9`.
   - `resumen_temperatura(celsius)`: devuelve un texto como `20.0 °C = 68.0 °F`, con un decimal en ambos valores.
   - Un bloque `__main__` que imprima `resumen_temperatura(20)` y, con formato de un decimal, `fahrenheit_a_celsius(68)` seguido de ` °C` (salida: `20.0 °C`).

2. `prueba_temperaturas.py` que importe las funciones y haga estas tres impresiones:
   - `celsius_a_fahrenheit(100)` con formato de un decimal.
   - `resumen_temperatura(20)`.
   - `fahrenheit_a_celsius(32)` con formato de un decimal, usando la importación `from temperaturas import fahrenheit_a_celsius`.

**Criterios de aceptación:**

- `python temperaturas.py` imprime:

  ```text
  20.0 °C = 68.0 °F
  20.0 °C
  ```

- `python prueba_temperaturas.py` imprime:

  ```text
  212.0
  20.0 °C = 68.0 °F
  0.0
  ```

- Las funciones no imprimen por sí mismas; las impresiones están en los bloques `__main__` o en el script de prueba.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

`temperaturas.py`:

```python
def celsius_a_fahrenheit(grados_c):
    return grados_c * 9 / 5 + 32


def fahrenheit_a_celsius(grados_f):
    return (grados_f - 32) * 5 / 9


def resumen_temperatura(celsius):
    fahrenheit = celsius_a_fahrenheit(celsius)
    return f'{celsius:.1f} °C = {fahrenheit:.1f} °F'


if __name__ == '__main__':
    print(resumen_temperatura(20))
    print(f'{fahrenheit_a_celsius(68):.1f} °C')
```

`prueba_temperaturas.py`:

```python
import temperaturas
from temperaturas import fahrenheit_a_celsius

print(f'{temperaturas.celsius_a_fahrenheit(100):.1f}')
print(temperaturas.resumen_temperatura(20))
print(f'{fahrenheit_a_celsius(32):.1f}')
```

Salidas:

```text
20.0 °C = 68.0 °F
20.0 °C
```

y

```text
212.0
20.0 °C = 68.0 °F
0.0
```

#### Por qué funciona

`temperaturas.py` define funciones puras: reciben un número y devuelven otro número o un texto, sin imprimir. El bloque `__main__` solo se ejecuta al lanzar `python temperaturas.py` directamente, por lo que al importarlo desde `prueba_temperaturas.py` no aparecen las líneas de la prueba. `prueba_temperaturas.py` usa las dos formas de importación: `import temperaturas` para llamar con el prefijo del módulo y `from temperaturas import fahrenheit_a_celsius` para usar el nombre directamente. Al ejecutarse desde la misma carpeta, Python encuentra `temperaturas.py` en su búsqueda de módulos.

#### Conceptos utilizados

- Creación de un módulo con funciones y bloque `__main__`.
- `import modulo`, `from modulo import nombre` y espacio de nombres.
- Funciones puras y formato con f-strings.
- Cálculos con expresiones aritméticas y paréntesis.

#### Errores habituales

- Imprimir dentro de `celsius_a_fahrenheit` o `resumen_temperatura` y duplicar líneas en `prueba_temperaturas.py`.
- Olvidar los paréntesis en `(grados_f - 32) * 5 / 9`: sin ellos, la multiplicación y la división se aplican solo al `32`, el resultado es incorrecto.
- Escribir el bloque `__main__` antes de definir las funciones y provocar `NameError`.
- Poner `prueba_temperaturas.py` en otra carpeta y ejecutar el comando desde fuera sin que `temperaturas.py` esté en la ruta de búsqueda.
- Usar `from temperaturas import *` cuando bastaba con importar los nombres necesarios.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Un script `factura.py` mezcla cálculos y presentación en un solo archivo:

```python
def precio_con_iva(precio, iva=21):
    return precio + precio * iva / 100


def total_linea(cantidad, precio, iva=21):
    return cantidad * precio_con_iva(precio, iva)


lineas = [('Cuaderno', 2, 4.5), ('Mochila', 1, 40)]
for nombre, cantidad, precio in lineas:
    print(f'{nombre}: {total_linea(cantidad, precio):.2f} €')
total = 0
for nombre, cantidad, precio in lineas:
    total = total + total_linea(cantidad, precio)
print(f'Total: {total:.2f} €')
```

Refactorízalo en dos módulos dentro de `python-curso`:

1. `calculos.py`: contiene `precio_con_iva(precio, iva=21)` y `total_linea(cantidad, precio, iva=21)`. No imprime nada al importarse. Opcionalmente incluye un bloque `__main__` que imprima `f'{total_linea(2, 4.5):.2f}'` para probarlo directamente.
2. `factura.py`: importa `calculos`, define `generar_factura(lineas, iva=21)` que devuelve un texto con una línea por artículo y una línea final `Total: ...`, y en su bloque `__main__` genera la factura de las líneas iniciales.

Después crea `prueba_factura.py` que importe `calculos` y `factura` y muestre:

```python
print(f'{calculos.precio_con_iva(100):.2f}')
print(factura.generar_factura([('Regla', 3, 2)], iva=10))
```

**Criterios de aceptación:**

- `python calculos.py` imprime `10.89` si incluyes el bloque de prueba.
- `python factura.py` imprime:

  ```text
  Cuaderno: 10.89 €
  Mochila: 48.40 €
  Total: 59.29 €
  ```

- `python prueba_factura.py` imprime:

  ```text
  121.00
  Regla: 6.60 €
  Total: 6.60 €
  ```

- `factura.py` no calcula impuestos por su cuenta: delega en `calculos` y no ejecuta la demostración al importarse.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

`calculos.py`:

```python
def precio_con_iva(precio, iva=21):
    return precio + precio * iva / 100


def total_linea(cantidad, precio, iva=21):
    return cantidad * precio_con_iva(precio, iva)


if __name__ == '__main__':
    print(f'{total_linea(2, 4.5):.2f}')
```

`factura.py`:

```python
import calculos


def generar_factura(lineas, iva=21):
    textos = []
    total = 0
    for nombre, cantidad, precio in lineas:
        importe = calculos.total_linea(cantidad, precio, iva)
        total = total + importe
        textos.append(f'{nombre}: {importe:.2f} €')
    textos.append(f'Total: {total:.2f} €')
    return '\n'.join(textos)


if __name__ == '__main__':
    lineas = [('Cuaderno', 2, 4.5), ('Mochila', 1, 40)]
    print(generar_factura(lineas))
```

`prueba_factura.py`:

```python
import calculos
import factura

print(f'{calculos.precio_con_iva(100):.2f}')
print(factura.generar_factura([('Regla', 3, 2)], iva=10))
```

Salidas:

```text
10.89
```

```text
Cuaderno: 10.89 €
Mochila: 48.40 €
Total: 59.29 €
```

```text
121.00
Regla: 6.60 €
Total: 6.60 €
```

#### Por qué funciona

`calculos.py` contiene las funciones de cálculo sin efectos secundarios: reciben los datos y devuelven el importe. `factura.py` importa el módulo y usa `calculos.total_linea(...)` en lugar de repetir la fórmula; así, si cambia el cálculo del IVA, solo se modifica un sitio. La función `generar_factura` construye las líneas en una lista y las une con `join`, sin imprimir. El bloque `__main__` de `factura.py` solo se ejecuta al lanzar ese archivo directamente; al importarlo desde `prueba_factura.py`, no se ejecuta la demostración y solo se define la función. El bloque `__main__` de `calculos.py` tampoco se ejecuta al importarse. `prueba_factura.py` usa el nombre cualificado `calculos.precio_con_iva` y `factura.generar_factura`, de modo que se ve a qué módulo pertenece cada función.

#### Conceptos utilizados

- Separación entre un módulo de cálculo y un módulo de presentación.
- Importación de un módulo propio y llamadas con prefijo.
- Funciones que reciben parámetros opcionales (`iva=21`) y devuelven valores.
- Formato de importes con `:.2f`, listas de líneas y `join`.
- Bloques `__main__` que no interfieren al importar.

#### Errores habituales

- Dejar el bucle que imprime la factura en el nivel superior de `factura.py` y conseguir que `prueba_factura.py` muestre la factura antigua al importarlo.
- Duplicar la fórmula del IVA en `factura.py` en lugar de llamar a `calculos.total_linea`.
- Hacer `from calculos import total_linea` y luego definir también una función `total_linea` en `factura.py`: el segundo nombre tapa al importado y genera confusión.
- Pasar `iva=10` a `generar_factura` pero olvidar pasarlo a `calculos.total_linea`, con lo que la prueba de la regla aplicaría el 21 % en lugar del 10 %.
- Hacer que `generar_factura` imprima en lugar de devolver el texto y luego intentar usarlo con `print` o unirlo con `join`, lo que produciría `None` o `TypeError`.

</details>

### Ejercicio 4. Nivel 4 — Resolución

Crea dos módulos en `python-curso` para valorar un inventario:

1. `catalogo.py`:
   - Constante `PRECIOS = {'cuaderno': 4.5, 'mochila': 40, 'boligrafo': 1.2}`.
   - `precio_producto(nombre)`: normaliza `nombre` con `.strip().lower()`; devuelve el precio si existe en `PRECIOS` o `0` si no existe. No modifica `PRECIOS`.
   - Un bloque `__main__` que imprima `precio_producto('Cuaderno')` (salida `4.5`).

2. `inventario.py`:
   - Importa `catalogo`.
   - `valor_inventario(inventario)`: recibe un diccionario `{producto: unidades}` y devuelve la suma de `unidades * catalogo.precio_producto(producto)`.
   - `productos_sin_stock(inventario)`: devuelve una lista ordenada alfabéticamente con los productos que tienen `0` unidades.
   - `resumen_inventario(inventario)`: devuelve un texto como `3 productos, valor 49.00 €, sin stock: boligrafo`; si no hay productos sin stock, termina en `sin stock: ninguno`.
   - Un bloque `__main__` que pruebe con `{'cuaderno': 2, 'mochila': 1, 'boligrafo': 0}` e imprima el resumen.

Después crea `prueba_inventario.py` que importe `precio_producto` de `catalogo` y las funciones necesarias de `inventario`, y pruebe:

```python
print(f'{precio_producto("Mochila"):.2f}')
print(productos_sin_stock({'cuaderno': 0, 'mochila': 2}))
print(resumen_inventario({'cuaderno': 0, 'mochila': 2}))
```

**Criterios de aceptación:**

- `python catalogo.py` imprime `4.5`.
- `python inventario.py` imprime `3 productos, valor 49.00 €, sin stock: boligrafo`.
- `python prueba_inventario.py` imprime:

  ```text
  40.00
  ['cuaderno']
  2 productos, valor 80.00 €, sin stock: cuaderno
  ```

- `catalogo.py` no importa `inventario.py`; la dependencia va solo de `inventario` hacia `catalogo`.
- Importar `inventario` desde `prueba_inventario.py` no ejecuta la demostración del bloque `__main__` de `inventario.py`.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

`catalogo.py`:

```python
PRECIOS = {'cuaderno': 4.5, 'mochila': 40, 'boligrafo': 1.2}


def precio_producto(nombre):
    clave = nombre.strip().lower()
    if clave in PRECIOS:
        return PRECIOS[clave]
    return 0


if __name__ == '__main__':
    print(precio_producto('Cuaderno'))
```

`inventario.py`:

```python
import catalogo


def valor_inventario(inventario):
    total = 0
    for producto, unidades in inventario.items():
        total = total + unidades * catalogo.precio_producto(producto)
    return total


def productos_sin_stock(inventario):
    vacios = []
    for producto, unidades in inventario.items():
        if unidades == 0:
            vacios.append(producto)
    return sorted(vacios)


def resumen_inventario(inventario):
    valor = valor_inventario(inventario)
    sin_stock = productos_sin_stock(inventario)
    if len(sin_stock) == 0:
        texto_sin_stock = 'ninguno'
    else:
        texto_sin_stock = ', '.join(sin_stock)
    return f'{len(inventario)} productos, valor {valor:.2f} €, sin stock: {texto_sin_stock}'


if __name__ == '__main__':
    demo = {'cuaderno': 2, 'mochila': 1, 'boligrafo': 0}
    print(resumen_inventario(demo))
```

`prueba_inventario.py`:

```python
from catalogo import precio_producto
from inventario import productos_sin_stock, resumen_inventario

print(f'{precio_producto("Mochila"):.2f}')
print(productos_sin_stock({'cuaderno': 0, 'mochila': 2}))
print(resumen_inventario({'cuaderno': 0, 'mochila': 2}))
```

Salidas:

```text
4.5
```

```text
3 productos, valor 49.00 €, sin stock: boligrafo
```

```text
40.00
['cuaderno']
2 productos, valor 80.00 €, sin stock: cuaderno
```

#### Por qué funciona

`catalogo.py` es un módulo base: solo conoce precios y cómo consultarlos, y no depende de ningún otro módulo propio. `inventario.py` importa `catalogo` y le pide el precio de cada producto; la dependencia es unidireccional (`inventario` → `catalogo`), así que no hay riesgo de importación circular y `catalogo` se puede probar o reutilizar por separado. Las funciones de `inventario` no imprimen y trabajan sobre el diccionario recibido sin modificarlo. `resumen_inventario` reutiliza `valor_inventario` y `productos_sin_stock` para no duplicar recorridos. Los bloques `__main__` permiten ejecutar cada módulo directamente como prueba y no se ejecutan al importarlo desde `prueba_inventario.py`. El valor del inventario de ejemplo es `2 * 4.5 + 1 * 40 + 0 * 1.2 = 49.00`.

#### Conceptos utilizados

- Módulos propios con dependencia unidireccional.
- `import modulo` y `from modulo import nombre`.
- Funciones puras, constantes y diccionarios.
- `sorted`, `join`, f-strings y bloques `__main__`.

#### Errores habituales

- Importar `catalogo` dentro de `precio_producto` o, peor, hacer que `catalogo` importe `inventario`: las importaciones van al principio del módulo y la dependencia debe ir en un solo sentido.
- Modificar `PRECIOS` para normalizar el nombre recibido; solo hay que normalizar la clave de búsqueda.
- Usar `inventario[producto]` dentro de `valor_inventario` en lugar de `catalogo.precio_producto(producto)`, duplicando el acceso al catálogo.
- Devolver los productos sin stock sin ordenar; el contrato pide una lista ordenada alfabéticamente.
- Olvidar el bloque `__main__` en `inventario.py` y ejecutar la prueba cada vez que se importa desde `prueba_inventario.py`.

</details>

### Reto opcional

Organiza en tres módulos un pequeño cálculo de presupuesto de viaje dentro de `python-curso`:

1. `datos.py`: constantes `PRECIO_ALOJAMIENTO = 45` (por noche) y `PRECIO_COMIDA = 18` (por persona y día).
2. `calculos.py`: importa las constantes desde `datos` con `from datos import PRECIO_ALOJAMIENTO, PRECIO_COMIDA` y define:
   - `coste_alojamiento(dias)`: `PRECIO_ALOJAMIENTO * dias`.
   - `coste_comida(personas, dias)`: `PRECIO_COMIDA * personas * dias`.
   - `coste_total(personas, dias)`: suma de las dos cantidades anteriores.
3. `informe.py`: importa `coste_total` con alias `from calculos import coste_total as total_viaje`, define `resumen_viaje(personas, dias)` que devuelva un texto como `2 personas, 3 días: 243.00 €` y en el bloque `__main__` imprime `resumen_viaje(2, 3)` y `resumen_viaje(4, 2)`.

**Criterios de aceptación:**

- `python informe.py` imprime:

  ```text
  2 personas, 3 días: 243.00 €
  4 personas, 2 días: 234.00 €
  ```

- `python -c "import informe"` no imprime nada (el bloque `__main__` no se ejecuta al importar).
- `datos.py` no importa ningún otro módulo; `calculos.py` solo importa `datos`; `informe.py` importa `calculos`. No hay dependencias circulares.
- `calculos.py` no contiene `print` fuera de un bloque `__main__` (en este caso no necesita bloque de prueba).

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

`datos.py`:

```python
PRECIO_ALOJAMIENTO = 45
PRECIO_COMIDA = 18
```

`calculos.py`:

```python
from datos import PRECIO_ALOJAMIENTO, PRECIO_COMIDA


def coste_alojamiento(dias):
    return PRECIO_ALOJAMIENTO * dias


def coste_comida(personas, dias):
    return PRECIO_COMIDA * personas * dias


def coste_total(personas, dias):
    return coste_alojamiento(dias) + coste_comida(personas, dias)
```

`informe.py`:

```python
from calculos import coste_total as total_viaje


def resumen_viaje(personas, dias):
    total = total_viaje(personas, dias)
    return f'{personas} personas, {dias} días: {total:.2f} €'


if __name__ == '__main__':
    print(resumen_viaje(2, 3))
    print(resumen_viaje(4, 2))
```

Salida esperada:

```text
2 personas, 3 días: 243.00 €
4 personas, 2 días: 234.00 €
```

#### Por qué funciona

Los tres módulos tienen responsabilidades escalonadas: `datos.py` guarda las constantes de configuración, `calculos.py` las importa y define las operaciones, e `informe.py` importa el cálculo que necesita y lo presenta. Las dependencias forman una cadena sin ciclos (`datos` ← `calculos` ← `informe`). El alias `total_viaje` deja claro en `resumen_viaje` qué se está calculando y evita confundirlo con un total genérico. Como los cálculos e impresiones de `informe.py` están en funciones y en el bloque `__main__`, importar el módulo no imprime nada. Para `2` personas y `3` días: alojamiento `45 * 3 = 135` y comida `18 * 2 * 3 = 108`, total `243.00`. Para `4` personas y `2` días: `45 * 2 = 90` y `18 * 4 * 2 = 144`, total `234.00`.

#### Conceptos utilizados

- Tres módulos con responsabilidades separadas y dependencias en cadena.
- `from ... import ...` y alias de funciones.
- Constantes en mayúsculas y funciones puras.
- Bloque `if __name__ == '__main__':` y formato con f-strings.

#### Errores habituales

- Hacer que `calculos.py` importe `informe.py` para imprimir desde el cálculo y crear una dependencia circular.
- Imprimir los resultados en el nivel superior de `informe.py` y conseguir que `import informe` muestre texto.
- Duplicar las constantes en `calculos.py` en lugar de importarlas de `datos.py`; si cambia el precio, habría que actualizar dos sitios.
- Usar `as total_viaje` y luego llamar a `coste_total`: el nombre original no está disponible con ese alias.
- Calcular la comida sin multiplicar por los días o el alojamiento multiplicando por personas cuando su tarifa no es por persona; revisa siempre las unidades de cada constante.

</details>

## Integración con el proyecto longitudinal

El gestor de tareas ha crecido hasta mezclar dos responsabilidades distintas en `gestor.py`: por un lado, las funciones que manipulan la lista de tareas y, por otro, el menú que habla con el usuario. Es el momento de separarlas en dos módulos dentro de `python-curso`:

- `tareas.py`: almacenamiento en memoria y lógica de las tareas. Solo define funciones; no pide datos por consola ni imprime en su nivel superior.
- `gestor.py`: interfaz de consola. Importa `tareas`, define las funciones `pedir_tarea` e `iniciar` y ejecuta `iniciar()` solo dentro del bloque `if __name__ == '__main__':`.

**Archivo 1: `tareas.py`**

```python
def texto_etiquetas(etiquetas, separador=', ', texto_vacio='sin etiquetas'):
    if len(etiquetas) == 0:
        return texto_vacio
    return separador.join(sorted(etiquetas))


def formatear_tarea(tarea, mostrar_id=True):
    estado = 'hecha' if tarea['hecha'] else 'pendiente'
    prefijo = f"{tarea['id']}. " if mostrar_id else ''
    return f"{prefijo}{tarea['titulo']} - {estado} [{texto_etiquetas(tarea['etiquetas'])}]"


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


def filtrar_tareas(tareas, criterio):
    resultado = []
    for tarea in tareas:
        if criterio(tarea):
            resultado.append(tarea)
    return resultado


def ordenar_tareas(tareas, clave, descendente=False):
    return sorted(tareas, key=clave, reverse=descendente)


def buscar_por_texto(tareas, texto, ignorar_mayusculas=True):
    if ignorar_mayusculas:
        buscado = texto.strip().lower()
        return filtrar_tareas(tareas, lambda tarea: buscado in tarea['titulo'].lower())
    buscado = texto.strip()
    return filtrar_tareas(tareas, lambda tarea: buscado in tarea['titulo'])


if __name__ == '__main__':
    ejemplo = [
        {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    ]
    print(formatear_tarea(ejemplo[0]))
```

**Archivo 2: `gestor.py`**

```python
import tareas


def pedir_tarea(lista):
    texto_id = input('Id de la tarea: ').strip()
    if not texto_id.isdigit():
        print('El id debe ser un número entero.')
        return None
    tarea = tareas.buscar_por_id(lista, int(texto_id))
    if tarea is None:
        print('Tarea no encontrada.')
    return tarea


def iniciar():
    lista = [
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
                nueva = tareas.crear_tarea(siguiente_id, titulo, texto)
                lista.append(nueva)
                print(f"Añadida con id {siguiente_id}: {titulo}")
                siguiente_id = siguiente_id + 1
        elif opcion == '2':
            if len(lista) == 0:
                print('No hay tareas.')
            else:
                ordenadas = tareas.ordenar_tareas(lista, lambda tarea: tarea['titulo'].lower())
                for tarea in ordenadas:
                    print(tareas.formatear_tarea(tarea))
        elif opcion == '3':
            texto = input('Texto a buscar: ')
            encontradas = tareas.buscar_por_texto(lista, texto)
            if len(encontradas) == 0:
                print('Sin resultados.')
            else:
                for tarea in encontradas:
                    print(f"{tarea['id']}. {tarea['titulo']}")
        elif opcion == '4':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                nuevo = input('Nuevo título: ').strip()
                if nuevo == '':
                    print('El título no puede estar vacío.')
                else:
                    tareas.editar_titulo(lista, tarea['id'], nuevo)
                    print('Título actualizado.')
        elif opcion == '5':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                estado = tareas.alternar_hecha(lista, tarea['id'])
                texto_estado = 'hecha' if estado else 'pendiente'
                print(f"Ahora está {texto_estado}: {tarea['titulo']}")
        elif opcion == '6':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                etiqueta = input('Etiqueta: ').strip().lower()
                if tareas.agregar_etiqueta(lista, tarea['id'], etiqueta):
                    print(f'Añadida la etiqueta: {etiqueta}')
                else:
                    print('La etiqueta no puede estar vacía.')
        elif opcion == '7':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                etiqueta = input('Etiqueta a quitar: ').strip().lower()
                if tareas.quitar_etiqueta(lista, tarea['id'], etiqueta):
                    print(f'Quitada la etiqueta: {etiqueta}')
                else:
                    print('Esa etiqueta no está en la tarea.')
        elif opcion == '8':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                tareas.eliminar_tarea(lista, tarea['id'])
                print(f"Eliminada: {tarea['titulo']}")
        elif opcion == '9':
            resumen = tareas.resumen_tareas(lista)
            print(f"Total: {resumen['total']} | Hechas: {resumen['hechas']} | Pendientes: {resumen['pendientes']}")
            print(f"Etiquetas: {resumen['etiquetas']}")
            print(f"Pendientes: {resumen['titulos_pendientes']}")
        elif opcion == 'fin':
            print('Gestor cerrado.')
        else:
            print('Opción no válida.')


if __name__ == '__main__':
    iniciar()
```

Observa las decisiones del reparto:

- `tareas.py` concentra todo lo que sabe de la estructura de una tarea: cómo se crea, cómo se muestra, cómo se busca, cómo se modifica y cómo se resume. No tiene `print` ni `input`; recibe listas y datos y devuelve resultados o modifica la lista que se le pasa.
- `gestor.py` solo se ocupa de la conversación con el usuario: mostrar el menú, pedir textos, validar que el id sea numérico, informar de errores y volcar el resumen. Traduce cada opción a una llamada a `tareas`.
- `gestor.py` importa `tareas`, pero `tareas.py` no importa `gestor`: la dependencia va en un solo sentido y no hay ciclos.
- En `gestor.py` la lista local se llama `lista` y no `tareas`, para no tapar el nombre del módulo importado. Si el parámetro de `pedir_tarea` se llamara `tareas`, dentro de la función `tareas.buscar_por_id(...)` intentaría buscar el atributo en una lista y fallaría con `AttributeError`.
- El bloque `if __name__ == '__main__':` hace que `gestor.py` se comporte como programa al ejecutarse directamente, pero que importar sus funciones desde otro archivo (por ejemplo, una futura prueba) no abra el menú.

**Comprobación directa del módulo de lógica:** ejecuta `python tareas.py` y verás la prueba rápida del bloque `__main__`:

```text
1. Comprar leche - pendiente [casa]
```

**Comprobación del programa completo:** ejecuta `python gestor.py` desde `python-curso` y prueba las opciones del menú. Una sesión de ejemplo (las líneas `Opción:`, `Título:` y similares muestran lo que escribe el usuario) es:

```text
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: 2
1. Comprar leche - pendiente [casa]
2. Estudiar Python - hecha [estudio, python]
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: 1
Título: Pagar la luz
Etiquetas separadas por comas (opcional): Casa, Servicios
Añadida con id 3: Pagar la luz
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: 2
1. Comprar leche - pendiente [casa]
2. Estudiar Python - hecha [estudio, python]
3. Pagar la luz - pendiente [casa, servicios]
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: 3
Texto a buscar: LUZ
3. Pagar la luz
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: fin
Gestor cerrado.
```

El comportamiento es el mismo que en la lección anterior, pero ahora la lógica se puede reutilizar o probar sin abrir el menú, y el menú se puede cambiar sin tocar el almacenamiento. Además, importar `tareas` desde otro archivo no imprime nada. En la lección siguiente convertirás estas funciones en un paquete con responsabilidades aún más claras (almacenamiento, lógica e interfaz) y carpetas propias para que el proyecto siga creciendo sin desorden.

## Resumen

Ideas clave:

- Cada archivo `.py` es un módulo y se importa por su nombre sin la extensión.
- `import modulo` importa el módulo completo y se usa `modulo.nombre`; `from modulo import nombre` trae nombres concretos; `as` sirve para crear alias.
- Un módulo se carga una sola vez: el código de nivel superior se ejecuta en la primera importación y no se repite en las siguientes.
- `if __name__ == '__main__':` ejecuta su bloque solo cuando el archivo se lanza directamente; al importarse no se ejecuta.
- Los módulos de lógica deben limitarse a definir funciones y constantes, sin `print`, `input` ni bucles en el nivel superior.
- Evita nombres propios iguales a módulos de la biblioteca estándar, imports circulares y `from modulo import *`.
- Las dependencias entre módulos deben ir en un solo sentido y cada módulo debe agrupar funciones con una responsabilidad coherente.

Comprueba que puedes:

- Crear un módulo con funciones y un bloque `__main__`, importarlo con `import`, con `from ... import` y con alias.
- Explicar por qué un módulo se ejecuta una sola vez y qué valor tiene `__name__` en cada caso.
- Diagnosticar un `ModuleNotFoundError`, un `ImportError` y un `AttributeError` de importación.
- Dividir un script en un módulo de lógica y otro de interfaz sin que al importar se ejecute el menú.

## Mini-proyecto: agenda de contactos en dos módulos

Organiza una agenda de contactos en `python-curso` con dos archivos:

1. `contactos.py`: módulo de lógica y almacenamiento en memoria. No debe imprimir nada en su nivel superior; sus funciones reciben y devuelven datos y no piden entrada por consola.
   - `crear_contacto(nombre, telefono, correo='')`: elimina espacios sobrantes de los tres campos. Devuelve `None` si el nombre queda vacío, si el teléfono queda vacío o si el teléfono contiene algo distinto de dígitos (usa `.isdigit()`). Si el correo queda vacío, guarda `''`. Si es válido, devuelve `{'nombre': ..., 'telefono': ..., 'correo': ...}`.
   - `agregar_contacto(agenda, contacto)`: si `contacto` es `None` devuelve `False`; si ya existe un contacto con el mismo nombre (sin distinguir mayúsculas ni espacios sobrantes) devuelve `False`; en caso contrario lo añade a `agenda` y devuelve `True`.
   - `buscar_contacto(agenda, nombre)`: devuelve el diccionario del contacto cuyo nombre coincide sin distinguir mayúsculas ni espacios sobrantes, o `None` si no existe.
   - `eliminar_contacto(agenda, nombre)`: busca el contacto por nombre; si no existe devuelve `False`; si existe lo elimina de `agenda` y devuelve `True`.
   - `resumen_agenda(agenda)`: devuelve `'Agenda vacía'` si la lista está vacía. Si hay contactos, devuelve un texto con una línea por contacto, ordenados alfabéticamente por nombre (sin distinguir mayúsculas) con el formato `Ana - 600111222 - ana@correo.es` o `Luis - 600333444 - sin correo` cuando no tiene correo.
   - Un bloque `if __name__ == '__main__':` con una prueba breve: crea una agenda vacía, agrega un contacto de ejemplo e imprime `True` y el resumen resultante.

2. `agenda.py`: archivo principal e interfaz de demostración. Importa `contactos` con `import contactos`, define una función `main()` sin argumentos y un bloque `__main__` que la llame. `main()` debe:
   - Crear una agenda vacía.
   - Intentar agregar estos contactos en este orden, creando cada uno con `contactos.crear_contacto(...)`:
     - `('  Ana ', '600111222', 'ana@correo.es')`
     - `('Luis', '600333444', '')`
     - `('Ana', '699999999', 'otra@correo.es')`
     - `('Marta', 'abc', 'marta@correo.es')`
     - `('Luis', '600555666', 'luis@correo.es')`
   - Imprimir `contactos.resumen_agenda(agenda)`.
   - Imprimir el teléfono de `contactos.buscar_contacto(agenda, ' LUIS ')` accediendo a la clave `'telefono'`.
   - Imprimir el resultado de `contactos.eliminar_contacto(agenda, 'Ana')`.
   - Imprimir otra vez `contactos.eliminar_contacto(agenda, 'Ana')`.
   - Imprimir `contactos.resumen_agenda(agenda)`.
   - Imprimir `repr(contactos.buscar_contacto(agenda, 'Ana'))`.

**Criterios de aceptación:**

- `python contactos.py` imprime:

  ```text
  True
  Ana - 600111222 - sin correo
  ```

- `python agenda.py` imprime:

  ```text
  Ana - 600111222 - ana@correo.es
  Luis - 600333444 - sin correo
  600333444
  True
  False
  Luis - 600333444 - sin correo
  None
  ```

- Ejecutar `python agenda.py` no muestra la prueba de `contactos.py` porque está protegida por el bloque `__main__`.
- `contactos.py` no importa `agenda.py` y sus funciones no imprimen ni piden datos.
- Los contactos duplicados por nombre y los teléfonos no numéricos se rechazan sin modificar la agenda.
- El nombre se normaliza con `.strip()` para guardarlo sin espacios sobrantes, y la búsqueda y la comparación de duplicados ignoran mayúsculas y espacios.
- El código incluye los bloques `__main__` en los dos archivos.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

`contactos.py`:

```python
def crear_contacto(nombre, telefono, correo=''):
    nombre = nombre.strip()
    telefono = telefono.strip()
    correo = correo.strip()
    if nombre == '' or telefono == '' or not telefono.isdigit():
        return None
    return {'nombre': nombre, 'telefono': telefono, 'correo': correo}


def agregar_contacto(agenda, contacto):
    if contacto is None:
        return False
    if buscar_contacto(agenda, contacto['nombre']) is not None:
        return False
    agenda.append(contacto)
    return True


def buscar_contacto(agenda, nombre):
    buscado = nombre.strip().lower()
    for contacto in agenda:
        if contacto['nombre'].strip().lower() == buscado:
            return contacto
    return None


def eliminar_contacto(agenda, nombre):
    contacto = buscar_contacto(agenda, nombre)
    if contacto is None:
        return False
    agenda.remove(contacto)
    return True


def resumen_agenda(agenda):
    if len(agenda) == 0:
        return 'Agenda vacía'
    ordenados = sorted(agenda, key=lambda contacto: contacto['nombre'].lower())
    lineas = []
    for contacto in ordenados:
        if contacto['correo'] == '':
            texto_correo = 'sin correo'
        else:
            texto_correo = contacto['correo']
        lineas.append(f"{contacto['nombre']} - {contacto['telefono']} - {texto_correo}")
    return '\n'.join(lineas)


if __name__ == '__main__':
    prueba = []
    print(agregar_contacto(prueba, crear_contacto('Ana', '600111222')))
    print(resumen_agenda(prueba))
```

`agenda.py`:

```python
import contactos


def main():
    agenda = []
    entradas = [
        ('  Ana ', '600111222', 'ana@correo.es'),
        ('Luis', '600333444', ''),
        ('Ana', '699999999', 'otra@correo.es'),
        ('Marta', 'abc', 'marta@correo.es'),
        ('Luis', '600555666', 'luis@correo.es'),
    ]
    for nombre, telefono, correo in entradas:
        nuevo = contactos.crear_contacto(nombre, telefono, correo)
        contactos.agregar_contacto(agenda, nuevo)
    print(contactos.resumen_agenda(agenda))
    encontrado = contactos.buscar_contacto(agenda, ' LUIS ')
    print(encontrado['telefono'])
    print(contactos.eliminar_contacto(agenda, 'Ana'))
    print(contactos.eliminar_contacto(agenda, 'Ana'))
    print(contactos.resumen_agenda(agenda))
    print(repr(contactos.buscar_contacto(agenda, 'Ana')))


if __name__ == '__main__':
    main()
```

Salidas:

```text
True
Ana - 600111222 - sin correo
```

```text
Ana - 600111222 - ana@correo.es
Luis - 600333444 - sin correo
600333444
True
False
Luis - 600333444 - sin correo
None
```

#### Por qué funciona

`contactos.py` agrupa la lógica de la agenda sin depender de la interfaz: `crear_contacto` valida y normaliza, `agregar_contacto` delega la detección de duplicados en `buscar_contacto`, `eliminar_contacto` vuelve a usar la búsqueda y `resumen_agenda` genera el texto ordenando una lista nueva con `sorted` y una `lambda` como clave. El bloque `__main__` permite probar el módulo directamente y no se ejecuta cuando `agenda.py` lo importa. `agenda.py` importa el módulo con `import contactos` y usa nombres cualificados, de modo que se distingue la interfaz de la lógica. Al ejecutar `agenda.py`, el bucle procesa cinco entradas: `'  Ana '` se guarda como `'Ana'`; `'Luis'` sin correo se guarda con `''`; la segunda `'Ana'` se rechaza por duplicada; `'Marta'` se rechaza porque `'abc'` no es numérico; y el segundo `'Luis'` también se rechaza por duplicado. Después se muestra el resumen ordenado, se busca a Luis con espacios y mayúsculas, se elimina a Ana una sola vez y se comprueba que la segunda eliminación devuelve `False` y que la búsqueda posterior devuelve `None`.

#### Conceptos utilizados

- Dos módulos con responsabilidades separadas: lógica y presentación.
- `import modulo`, llamadas cualificadas y bloque `if __name__ == '__main__':`.
- Funciones con valores por defecto, validación con `None` e `.isdigit()`.
- Búsqueda, normalización con `.strip()` y `.lower()`, `sorted` con `key` y `lambda`, `join`.
- Listas de diccionarios y modificación controlada de la lista recibida.

#### Errores habituales

- Poner el `print` de la prueba de `contactos.py` en el nivel superior y hacer que `agenda.py` muestre `True` y el resumen de prueba antes de sus propias líneas.
- Llamar a `crear_contacto(...)` y pasar el resultado sin comprobar `None`: `agregar_contacto` ya lo valida y devuelve `False`, pero no debe intentar leer `contacto['nombre']` de `None`.
- Guardar el nombre con los espacios originales (`'  Ana '`) y comparar después sin `.strip()`; el duplicado no se detectaría.
- Rechazar un teléfono válido con `.isdigit()` porque contiene espacios o guiones; el contrato pide solo dígitos, así que el teléfono debe escribirse como `'600111222'`.
- Ordenar `agenda` con `.sort()` y modificar el orden de la lista original al generar el resumen; es preferible `sorted`.
- Imprimir dentro de `resumen_agenda` en vez de devolver el texto; el contrato pide un texto y el archivo principal decide mostrarlo.
- Usar `from contactos import *` y perder claridad sobre qué funciones pertenecen a la lógica.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `contactos.py`, `agenda.py`, `tareas.py` y `gestor.py`; comprueba que las salidas coinciden con las esperadas y que importar los módulos de lógica no imprime nada.
2. Explica con tus palabras qué hace `if __name__ == '__main__':`, por qué un módulo se ejecuta una sola vez y en qué se diferencian `import contactos` y `from contactos import crear_contacto`.
3. Compara tu solución del mini-proyecto con la oculta y anota si pusiste código ejecutable en el nivel superior de un módulo, si creaste una dependencia circular o si un nombre importado tapaba una variable local.

Criterios de revisión: módulos con responsabilidades claras, imports al principio y sin `*`, bloques `__main__` correctos, dependencias unidireccionales y salidas idénticas a las esperadas.

**Estado:** lección «Módulos e imports», pendiente de autoevaluación. Unidad «Funciones y diseño modular» avanzando; siguiente lección: «Paquetes y organización».

## Recursos

- [Modules](https://docs.python.org/3/tutorial/modules.html): capítulo oficial sobre módulos, búsqueda de módulos, paquetes e importaciones.
- [The import system](https://docs.python.org/3/reference/import.html): referencia del sistema de importación, incluida la caché de módulos y la ejecución al importar.
- [The `__main__` module](https://docs.python.org/3/library/__main__.html#module-__main__): explica el valor de `__name__ == '__main__'` y cómo estructurar scripts ejecutables.
- [PEP 8 — Imports](https://peps.python.org/pep-0008/#imports): convenciones de colocación, agrupación y estilo de las sentencias `import`.
- [PEP 8 — Module Level Dunder Names / Module Names](https://peps.python.org/pep-0008/#module-names): recomienda nombres de módulo cortos, en minúsculas y sin colisiones con la biblioteca estándar.

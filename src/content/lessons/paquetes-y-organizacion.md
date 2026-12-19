---
title: 'Paquetes y organización'
description: 'Organizar módulos en paquetes con __init__.py, elegir imports absolutos o relativos, repartir responsabilidades y evitar dependencias circulares.'
course: python
unit: 'Funciones y diseño modular'
order: 30
---

# Paquetes y organización

## De módulos sueltos a paquetes

Cuando un proyecto crece, los módulos empiezan a multiplicarse: uno para el almacenamiento, otro para los cálculos, otro para dar formato a los textos, otro para el menú. Tenerlos todos sueltos en la misma carpeta funciona un tiempo, pero cuesta ver qué pertenece a qué y qué depende de qué. Para agrupar módulos relacionados, Python usa **paquetes**.

Un paquete es una carpeta que contiene módulos y un archivo especial llamado `__init__.py`. El nombre de la carpeta es el nombre del paquete, y los módulos que contiene se identifican con el nombre del paquete, un punto y el nombre del módulo. Por ejemplo, imagina esta estructura dentro de `python-curso`:

```text
python-curso/
├── utilidades/
│   ├── __init__.py
│   ├── texto.py
│   └── numeros.py
└── programa.py
```

La carpeta `utilidades/` es un paquete con dos módulos: `utilidades.texto` y `utilidades.numeros`. Desde `programa.py` puedes importar una función concreta indicando la ruta completa:

```python
from utilidades.texto import limpiar

print(limpiar('  hola   mundo  '))
```

El nombre después de `from` ya no es solo el archivo: es la ruta del módulo dentro del paquete, separada por puntos. También puedes importar el módulo completo y llamar a sus funciones con el prefijo:

```python
import utilidades.numeros

print(utilidades.numeros.doble(4))
```

En ambos casos, Python busca la carpeta `utilidades` a partir del directorio donde estás ejecutando el programa (o de las rutas de búsqueda de módulos). Por eso es importante ejecutar `python programa.py` desde `python-curso`, la carpeta que contiene el paquete, y no desde dentro de `utilidades/`.

> **Idea clave:** un módulo es un archivo `.py`; un paquete es una carpeta con módulos y un `__init__.py`. El punto en `paquete.modulo` representa la jerarquía de carpetas.

## `__init__.py`: qué hace y cuándo reexportar

El archivo `__init__.py` marca una carpeta como paquete regular y se ejecuta cuando Python importa el paquete o cualquiera de sus módulos. Puede estar vacío, pero lo habitual es escribir al menos un **docstring** que explique para qué sirve el paquete:

```python
"""Utilidades para trabajar con texto y números."""
```

Eso es todo lo que necesita un paquete pequeño para funcionar y para que el código sea legible. Además de documentar, `__init__.py` puede **reexportar** nombres para que formen parte de la interfaz pública del paquete. Supón que `utilidades/texto.py` define `limpiar` y `contar`, y que `utilidades/numeros.py` define `doble`. Si en `utilidades/__init__.py` escribes:

```python
"""Utilidades para trabajar con texto y números."""

from .texto import limpiar
```

entonces desde fuera puedes escribir `from utilidades import limpiar` sin indicar el módulo interno. El punto de `from .texto` significa «el módulo `texto` de este mismo paquete»; lo verás con detalle en el apartado siguiente. En cambio, `from utilidades import contar` falla, porque `contar` no se ha reexportado en `__init__.py`. Para usarla tienes dos opciones:

- Importarla de su módulo: `from utilidades.texto import contar`.
- Añadir `from .texto import contar` a `__init__.py` si quieres que forme parte de la API pública del paquete.

No todo debe reexportarse. Un `__init__.py` cargado de imports hace que importar cualquier rincón del paquete ejecute y cargue todos sus módulos, lo que puede aumentar el tiempo de arranque y, sobre todo, provocar importaciones circulares inesperadas. Un buen criterio para un proyecto pequeño es:

- Deja `__init__.py` con un docstring si el paquete tiene varios módulos con responsabilidades separadas y quieres que cada uno se importe explícitamente.
- Reexporta en `__init__.py` solo las funciones o clases que forman la interfaz pública estable del paquete, como harás en el mini-proyecto.

> **Advertencia:** el código de `__init__.py` se ejecuta al importar. No pongas ahí `print`, `input`, bucles de menú ni lecturas de archivos: cualquiera que importe un submódulo del paquete sufrirá esos efectos secundarios sin esperarlo.

Desde Python 3.3 existen también los **paquetes de espacio de nombres** (_namespace packages_), que son carpetas sin `__init__.py`. Sirven para repartir un mismo paquete en varias carpetas y tienen casos de uso avanzados. En este curso y en proyectos pequeños, incluye siempre `__init__.py` para que la intención sea explícita y las herramientas lo reconozcan sin ambigüedad.

## Imports absolutos y relativos

Dentro de un paquete puedes escribir los imports de dos formas. La primera es el **import absoluto**: indica la ruta completa desde el paquete de nivel superior, como `from utilidades.texto import limpiar`. La segunda es el **import relativo**: indica la ruta respecto al módulo actual usando puntos:

- `.texto` significa «el módulo `texto` que está en este mismo paquete».
- `..precios` significa «el módulo `precios` que está en el paquete padre», es decir, un nivel por encima.

Por ejemplo, si dentro de `utilidades/` creas `formato.py` y quieres usar `limpiar` de `texto.py`, puedes hacerlo de cualquiera de las dos maneras:

```python
from utilidades.texto import limpiar
```

```python
from .texto import limpiar
```

Ambas funcionan cuando el código se ejecuta como parte del paquete. La diferencia es de claridad y de acoplamiento:

| Forma             | Ejemplo                                | Ventaja                                                        | Inconveniente                                                         |
| ----------------- | -------------------------------------- | -------------------------------------------------------------- | --------------------------------------------------------------------- |
| Absoluta          | `from utilidades.texto import limpiar` | Se ve la ruta completa desde cualquier archivo                 | Repite el nombre del paquete y hay que cambiarlo si se renombra       |
| Relativa          | `from .texto import limpiar`           | Corta dentro del paquete y sobrevive a renombrar el paquete    | Solo funciona dentro de un paquete; puede confundir si hay muchos `.` |
| Relativa al padre | `from ..precios import ...`            | Útil en subpaquetes para acceder a un módulo hermano del padre | Abusar de `..` complica seguir la ruta                                |

PEP 8 recomienda los imports absolutos como opción por defecto porque dejan claro de dónde sale cada nombre. En paquetes pequeños, los relativos también son muy legibles y evitan repetir el nombre del paquete. Lo importante es elegir un criterio coherente en todo el proyecto; en el gestor de tareas usarás imports absolutos, y en los paquetes pequeños de los ejemplos verás relativos para que practiques ambos.

Los imports relativos tienen una limitación importante: solo funcionan cuando Python sabe a qué paquete pertenece el archivo. Si ejecutas directamente un módulo que está dentro del paquete, Python lo trata como un script suelto y pierde la referencia del paquete. Por ejemplo, si `utilidades/informe.py` usa `from .texto import limpiar` y ejecutas `python utilidades/informe.py` desde `python-curso`, el error termina así:

```text
ImportError: attempted relative import with no known parent package
```

La forma correcta de ejecutar un módulo que vive dentro de un paquete es lanzarlo como módulo con la opción `-m` desde la carpeta que contiene el paquete:

```text
python -m utilidades.informe
```

También puedes tener un archivo principal fuera del paquete, como `programa.py`, que importe el paquete y se ejecute con `python programa.py`. Si el módulo usa imports absolutos y lo ejecutas directamente, el error es distinto:

```text
ModuleNotFoundError: No module named 'utilidades'
```

En ese caso Python añade al inicio de la búsqueda la carpeta del script (`utilidades/`) en lugar de su carpeta padre (`python-curso/`), así que no encuentra el paquete. La regla práctica es sencilla: **los módulos de un paquete no se ejecutan directamente; se ejecutan desde la raíz del proyecto con un archivo principal o con `python -m`**.

## Responsabilidades y dirección de las dependencias

Organizar un proyecto no consiste solo en repartir archivos, sino en decidir qué sabe cada módulo y de quién depende. Un paquete bien organizado agrupa lo que cambia por el mismo motivo y evita que dos módulos se necesiten mutuamente.

Imagina el gestor de tareas dividido en tres capas dentro de un paquete `gestor_tareas`:

- **Almacenamiento:** conoce la estructura de los datos y las operaciones básicas sobre la lista: crear la lista inicial, buscar por id, añadir y eliminar. No sabe de menús ni de cómo se muestran las etiquetas.
- **Lógica:** conoce las reglas de negocio: cómo se crea una tarea con etiquetas normalizadas, cómo se edita un título, cómo se resume o se ordena una lista. Puede pedirle datos al almacenamiento, pero no habla con el usuario.
- **Interfaz:** habla con el usuario: muestra el menú, pide datos por consola, valida lo que escribe la persona y muestra los resultados. Usa el almacenamiento y la lógica según lo que haga falta.

Las dependencias deben apuntar en un solo sentido:

```text
gestor.py  →  interfaz.py  →  logica.py  →  almacenamiento.py
                    └──────────────────────────↑
```

La interfaz puede usar tanto la lógica como el almacenamiento; la lógica solo usa el almacenamiento; el almacenamiento no importa nada del paquete. Esta dirección tiene varias consecuencias prácticas:

- Puedes probar `almacenamiento.py` o `logica.py` sin abrir el menú ni simular entradas de teclado.
- Si cambias el texto de un mensaje o añades una opción al menú, solo tocas la interfaz.
- Si cambias la forma de guardar las tareas, el cambio queda concentrado en el almacenamiento.
- No hay importaciones circulares, porque ningún módulo de una capa inferior importa a uno de una capa superior.

Una **importación circular** ocurre cuando el módulo `a` importa `b` y `b` importa `a`. Al cargar uno de los dos, el otro intenta usar un nombre que todavía no se ha definido y la importación falla con un error como `ImportError: cannot import name ... from partially initialized module ... (most likely due to a circular import)`. Si dos módulos se necesitan mutuamente, casi siempre es señal de que algo compartido debe bajar de capa: por ejemplo, una función de búsqueda que usan tanto la lógica como la interfaz pertenece al almacenamiento, o a un módulo común de nivel inferior.

No hace falta crear un paquete para dos funciones sueltas ni un archivo por cada función. Empieza con módulos claros y agrúpalos en un paquete cuando empiecen a aparecer responsabilidades distintas que cambian por separado, como ocurre ahora con el gestor de tareas.

## Ejemplo guiado

**Problema:** organiza unas operaciones geométricas en un paquete `geometria` con áreas, perímetros y un informe que combine ambos. Crea además un archivo `medir.py` en la raíz de `python-curso` que use el paquete.

**Estructura de archivos:**

```text
python-curso/
├── geometria/
│   ├── __init__.py
│   ├── areas.py
│   ├── perimetros.py
│   └── informe.py
└── medir.py
```

**Archivo `geometria/__init__.py`:**

```python
"""Cálculos geométricos básicos."""

from .informe import resumen_rectangulo
```

**Archivo `geometria/areas.py`:**

```python
def area_rectangulo(base, altura):
    return base * altura


def area_triangulo(base, altura):
    return base * altura / 2
```

**Archivo `geometria/perimetros.py`:**

```python
def perimetro_rectangulo(base, altura):
    return 2 * (base + altura)
```

**Archivo `geometria/informe.py`:**

```python
from .areas import area_rectangulo
from .perimetros import perimetro_rectangulo


def resumen_rectangulo(base, altura):
    area = area_rectangulo(base, altura)
    perimetro = perimetro_rectangulo(base, altura)
    return f'Rectángulo {base}x{altura}: área {area}, perímetro {perimetro}'


if __name__ == '__main__':
    print(resumen_rectangulo(4, 3))
```

**Archivo `medir.py`:**

```python
from geometria import resumen_rectangulo
from geometria.areas import area_triangulo


def main():
    print(resumen_rectangulo(4, 3))
    print(area_triangulo(4, 3))


if __name__ == '__main__':
    main()
```

**Ejecución:**

- `python medir.py` desde `python-curso` muestra:

```text
Rectángulo 4x3: área 12, perímetro 14
6.0
```

- `python -m geometria.informe` desde `python-curso` muestra:

```text
Rectángulo 4x3: área 12, perímetro 14
```

- `python geometria/informe.py` falla con el error principal:

```text
ImportError: attempted relative import with no known parent package
```

**Lectura paso a paso:**

- `areas.py` y `perimetros.py` son módulos de la base: no importan nada del paquete y contienen funciones puras que reciben números y devuelven números. Son fáciles de probar por separado.
- `informe.py` usa imports relativos (`from .areas import ...` y `from .perimetros import ...`) para acceder a sus módulos hermanos. No conoce `medir.py`: el paquete no depende del programa que lo usa.
- `__init__.py` reexporta `resumen_rectangulo`. Gracias a esa línea, `from geometria import resumen_rectangulo` funciona desde `medir.py`. Como efecto colateral, importar el paquete carga también `informe.py`, `areas.py` y `perimetros.py`; por eso esos módulos solo definen funciones y no imprimen nada en su nivel superior.
- `medir.py` vive fuera del paquete. Importa la función pública desde `geometria` y, además, importa `area_triangulo` directamente de su submódulo `geometria.areas` sin necesidad de reexportarla. Ambas formas son válidas: usa la API pública del paquete para lo principal y el módulo concreto cuando necesitas algo más específico.
- El bloque `if __name__ == '__main__':` de `medir.py` y de `informe.py` permite ejecutarlos como programa principal sin que impriman nada cuando otro archivo los importa. La opción `python -m geometria.informe` ejecuta `informe.py` con el contexto del paquete, de modo que los imports relativos funcionan.
- El error de ejecutar directamente `geometria/informe.py` no significa que el código esté mal: significa que se ha lanzado de la forma equivocada. Se corrige ejecutando `python medir.py` o `python -m geometria.informe` desde la raíz.

**Modificación propuesta:** añade a `geometria/areas.py` la constante `PI = 3.1416` y una función `area_circulo(radio)` que use `PI`. Crea `geometria/circulos.py` con su propia constante `PI = 3.1416` y `perimetro_circulo(radio)`. Úsala desde `medir.py` con `from geometria.circulos import perimetro_circulo` y comprueba que `perimetro_circulo(3)` imprime `18.8496`. Después reexporta `area_circulo` en `__init__.py` y llama a `from geometria import area_circulo`; comprueba que `area_circulo(3)` imprime `28.2744`. Observa que añadir un módulo nuevo dentro del paquete no obliga a tocar los demás si no cambian sus responsabilidades.

## Laboratorio práctico

**Objetivo:** crear un paquete `matematicas` con dos módulos, importarlo desde un script raíz, reexportar una función en `__init__.py` y comprobar la diferencia entre ejecutar un módulo directamente y hacerlo con `python -m`.

**Archivos:** una carpeta `matematicas/` dentro de `python-curso`, con `__init__.py`, `basicas.py`, `potencias.py`, `informe.py` y `volumen.py`; además, `demostracion.py` y `prueba_init.py` en la raíz de `python-curso`.

**Pasos:**

1. Crea la carpeta `matematicas` y dentro estos dos archivos.

   `matematicas/__init__.py`:

   ```python
   """Operaciones matemáticas básicas."""
   ```

   `matematicas/basicas.py`:

   ```python
   def sumar(a, b):
       return a + b


   def restar(a, b):
       return a - b
   ```

   `matematicas/potencias.py`:

   ```python
   def al_cuadrado(numero):
       return numero * numero


   def al_cubo(numero):
       return numero * numero * numero
   ```

2. Crea `demostracion.py` en `python-curso`:

   ```python
   from matematicas.basicas import restar, sumar
   from matematicas.potencias import al_cubo

   print(sumar(2, 3))
   print(restar(10, 4))
   print(al_cubo(2))
   ```

   Ejecuta `python demostracion.py`. Debes ver:

   ```text
   5
   6
   8
   ```

3. Añade a `matematicas/__init__.py` la línea `from .basicas import sumar` debajo del docstring. Crea `prueba_init.py` en `python-curso`:

   ```python
   from matematicas import sumar

   print(sumar(7, 8))
   ```

   Ejecuta `python prueba_init.py`. Debes ver:

   ```text
   15
   ```

   La importación funciona aunque `basicas.py` no esté en la línea del `from`: `__init__.py` ha reexportado `sumar`.

4. Crea `matematicas/informe.py`:

   ```python
   from .basicas import sumar
   from .potencias import al_cuadrado


   def resumen(numero):
       return f'{numero} + 5 = {sumar(numero, 5)}; {numero} al cuadrado = {al_cuadrado(numero)}'


   if __name__ == '__main__':
       print(resumen(4))
   ```

   - Ejecuta `python matematicas/informe.py` desde `python-curso`. Verás el error `ImportError: attempted relative import with no known parent package`: el módulo usa un import relativo y se ha lanzado como script suelto.
   - Ejecuta ahora `python -m matematicas.informe` desde `python-curso`. Debes ver:

   ```text
   4 + 5 = 9; 4 al cuadrado = 16
   ```

5. Crea `matematicas/volumen.py` con `volumen_cubo(lado)` que devuelva `lado * lado * lado`. Añade al final de `demostracion.py`:

   ```python
   from matematicas.volumen import volumen_cubo

   print(volumen_cubo(3))
   ```

   Ejecuta de nuevo `python demostracion.py`. La salida completa debe ser:

   ```text
   5
   6
   8
   27
   ```

**Resultado esperado:** sabes crear un paquete con varios módulos, importar desde la raíz, reexportar una función en `__init__.py`, ejecutar un módulo interno con `python -m` y reconocer el error de ejecutarlo directamente.

**Errores previsibles y pistas:**

- Si aparece `ModuleNotFoundError: No module named 'matematicas'`, comprueba que ejecutas desde `python-curso` y que la carpeta `matematicas` está justo dentro de ella, no dentro de otra subcarpeta.
- Si `from matematicas import sumar` falla con `ImportError: cannot import name 'sumar' from 'matematicas'`, revisa que la línea `from .basicas import sumar` está en `matematicas/__init__.py` y bien escrita.
- Si `python matematicas/informe.py` falla, es lo esperado en este paso: usa `python -m matematicas.informe` desde `python-curso`.
- Si `python -m matematicas.informe` dice `No module named matematicas`, estás ejecutando desde una carpeta distinta de `python-curso`.
- Si añades `volumen.py` pero `from matematicas.volumen import volumen_cubo` falla, comprueba que el archivo está dentro de la carpeta `matematicas` y que el nombre no tiene mayúsculas ni guiones.

## Errores frecuentes y depuración

| Síntoma                                                                                                                    | Causa probable                                                                                             | Cómo localizarlo y corregirlo                                                                                                                   |
| -------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| `ModuleNotFoundError: No module named 'gestor_tareas'` al ejecutar `python gestor_tareas/interfaz.py` o desde otra carpeta | Se lanzó un módulo interno directamente o la carpeta raíz no está en la ruta de búsqueda                   | Ejecuta `python gestor.py` desde la carpeta que contiene el paquete, o `python -m gestor_tareas.interfaz` desde esa misma carpeta               |
| `ImportError: attempted relative import with no known parent package`                                                      | Un módulo con imports relativos (`from .modulo import ...`) se ejecutó como script suelto                  | Ejecuta el archivo raíz que importa el paquete o usa `python -m paquete.modulo` desde la raíz                                                   |
| `ImportError: attempted relative import beyond top-level package`                                                          | Un import relativo con `..` intenta salir por encima del paquete de nivel superior                         | Revisa el número de puntos o usa un import absoluto desde el paquete de nivel superior                                                          |
| `ImportError: cannot import name 'contar' from 'utilidades'`                                                               | El nombre existe en un submódulo pero no se reexportó en `__init__.py`, o está mal escrito                 | Importa del submódulo (`from utilidades.texto import contar`) o añade la reexportación deliberada en `__init__.py`                              |
| `AttributeError: module 'utilidades' has no attribute 'contar'`                                                            | Se usó `utilidades.contar` sin reexportarlo o con otro nombre                                              | Usa `utilidades.texto.contar` o reexporta el nombre; comprueba la ortografía                                                                    |
| `ImportError: cannot import name '...' from partially initialized module '...' (most likely due to a circular import)`     | Dos módulos se importan mutuamente; uno encuentra el otro a medio cargar                                   | Dibuja las dependencias y rompe el ciclo: mueve lo compartido a un módulo inferior o unifica la dirección de las dependencias                   |
| Un `print`, un menú o una lectura de datos aparecen al importar un paquete                                                 | Hay código ejecutable en `__init__.py` o en el nivel superior de un módulo                                 | Deja en el nivel superior solo definiciones y constantes; protege las pruebas con `if __name__ == '__main__':` y evita efectos en `__init__.py` |
| `SyntaxError` o `ModuleNotFoundError` con una carpeta llamada `gestor-tareas` o `Mis Utilidades`                           | El nombre del paquete no es un identificador válido para `import`                                          | Usa minúsculas, sin espacios ni guiones: `gestor_tareas`, `mis_utilidades`; el guion no se puede escribir en `from gestor-tareas import ...`    |
| `ModuleNotFoundError` en Linux aunque en Windows funcione                                                                  | Se escribió el import con mayúsculas o minúsculas distintas de las del archivo o carpeta                   | Usa siempre el nombre exacto en minúsculas; en Linux los nombres distinguen mayúsculas de minúsculas                                            |
| Un cambio en un módulo no parece aplicarse al ejecutar otro programa                                                       | Se está ejecutando un archivo con otro nombre o una copia en otra carpeta, o se importó un módulo distinto | Revisa la ruta con la que ejecutas y la estructura de carpetas; borra copias antiguas como el `tareas.py` anterior si ya no se usan             |
| Al trabajar con paquetes aparecen carpetas `__pycache__`                                                                   | Python guarda ahí los módulos compilados en bytecode de forma automática                                   | No las edites ni las incluyas en el control de versiones; se regeneran solas                                                                    |

> **Advertencia:** cuando un import falla, lee primero la última línea del error y después la ruta de archivos del traceback. En los errores de paquetes, distinguir entre `ModuleNotFoundError`, `ImportError` de nombre y `ImportError` de import relativo ahorra mucho tiempo.

## Buenas prácticas y criterio profesional

- **Reglas del lenguaje:** una carpeta con `__init__.py` es un paquete regular; los módulos se identifican con la ruta separada por puntos (`paquete.modulo`). El `__init__.py` se ejecuta al importar el paquete o cualquiera de sus submódulos. Los imports relativos (`.` y `..`) solo son válidos dentro de un paquete y necesitan ejecutarse como paquete (`python -m` o desde un archivo raíz).
- **Convenciones aceptadas:** nombres de paquetes y módulos cortos, en minúsculas, sin guiones, espacios ni tildes; con guion bajo si hace falta (`gestor_tareas`, `utilidades_texto`). Evita nombres que choquen con módulos de la biblioteca estándar. Escribe los imports al principio del archivo, una sentencia por línea, agrupados por procedencia, y evita `from paquete import *`. Deja un docstring breve en `__init__.py`.
- **Preferencia de estilo:** usa imports absolutos por defecto para que la ruta completa sea visible; dentro de un paquete pequeño, los relativos entre módulos hermanos también son razonables. Elige un criterio y mantenlo en todo el proyecto. Reexporta en `__init__.py` solo la API pública que quieras ofrecer; no lo conviertas en un cajón de sastre.
- **Decisión de contexto:** en un proyecto junior, un paquete con dos o tres módulos y dependencias en un solo sentido suele ser suficiente. No crees subpaquetes ni capas extra si no hay responsabilidades distintas que lo justifiquen. Un archivo raíz fino que solo importa y llama a `iniciar()` o `main()` es más fácil de leer que un `main.py` que además hace de almacenamiento y de lógica. No incluyas carpetas `__pycache__` ni archivos `.pyc` en Git: son artefactos generados por Python.

> **Consejo:** antes de crear un paquete, escribe en papel o en un comentario la lista de módulos y qué importa cada uno. Si aparece una flecha de ida y vuelta, aún no has terminado el diseño: mueve la parte compartida hacia abajo o simplifica las responsabilidades.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución. Crea los paquetes y los archivos raíz en `python-curso` y ejecuta los comandos desde esa carpeta.

### Ejercicio 1. Nivel 1 — Comprensión

En una carpeta hay un paquete `utilidades` y un programa `programa.py`:

```text
python-curso/
├── utilidades/
│   ├── __init__.py
│   ├── texto.py
│   └── numeros.py
└── programa.py
```

`utilidades/__init__.py`:

```python
"""Utilidades de ejemplo."""

from .texto import limpiar
```

`utilidades/texto.py`:

```python
def limpiar(texto):
    return ' '.join(texto.split())


def contar(texto):
    return len(limpiar(texto).split())
```

`utilidades/numeros.py`:

```python
from .texto import contar


def doble(numero):
    return numero * 2


def resumen_numeros(texto):
    return f'{contar(texto)} palabras; doble de 5 = {doble(5)}'
```

`programa.py`:

```python
from utilidades import limpiar
from utilidades.numeros import doble

print(limpiar('  hola   mundo '))
print(doble(21))
```

Responde:

1. ¿Qué imprime `python programa.py`?
2. ¿Qué ocurre si se cambia la primera línea de `programa.py` por `from utilidades import contar`? ¿Cómo se puede corregir sin tocar `texto.py` de las dos formas posibles?
3. Si `utilidades/__init__.py` incluyera además `print('Cargando utilidades')`, ¿en qué orden se vería esa línea al ejecutar `programa.py` y por qué se considera una mala práctica?
4. ¿Qué ocurre si se mueve `programa.py` dentro de la carpeta `utilidades/` y se ejecuta `python utilidades/programa.py` desde `python-curso`? ¿Cómo se llama el error principal?

**Pista:** fíjate en qué nombres se han importado en `__init__.py` y en dónde busca Python el paquete cuando ejecutas un script desde dentro de una carpeta.

**Criterios de aceptación:** las dos salidas exactas y el error del apartado 4, la razón por la que `contar` no está disponible desde `utilidades`, dos formas de corregirlo y la explicación del efecto secundario de `__init__.py`.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

1. `python programa.py` imprime:

   ```text
   hola mundo
   42
   ```

2. `from utilidades import contar` falla con el error principal:

   ```text
   ImportError: cannot import name 'contar' from 'utilidades'
   ```

   En Python 3.14 el mensaje completo añade después la ruta del `__init__.py`. `contar` está definida en `texto.py`, pero `__init__.py` solo reexporta `limpiar`, así que el nombre no existe en el espacio de nombres del paquete. Se corrige importándola de su módulo con `from utilidades.texto import contar`, o añadiendo `from .texto import contar` a `utilidades/__init__.py` si se quiere que forme parte de la API pública.

3. `Cargando utilidades` aparecería una sola vez, antes de `hola mundo` y `42`. Al importar `utilidades` —y también al importar `utilidades.numeros`, porque primero se carga el paquete— Python ejecuta `__init__.py`, que imprime la línea. Es una mala práctica porque cualquier persona que importe el paquete o uno de sus módulos sufrirá un efecto secundario no relacionado con la importación; además, ensucia las salidas de pruebas y programas que esperan datos limpios.

4. Al ejecutar `python utilidades/programa.py`, Python añade la carpeta `utilidades/` al inicio de la ruta de búsqueda, no su carpeta padre `python-curso/`, y no encuentra el paquete. El error principal es:

   ```text
   ModuleNotFoundError: No module named 'utilidades'
   ```

   Los archivos raíz que importan un paquete deben quedarse fuera de la carpeta del paquete. Si se quiere un módulo interno ejecutable, se usa `python -m` desde `python-curso`.

#### Por qué funciona

`utilidades/__init__.py` se ejecuta al cargar el paquete y decide qué nombres quedan disponibles con `from utilidades import ...`. Los módulos internos se pueden importar siempre por su ruta (`utilidades.texto`, `utilidades.numeros`), estén o no reexportados. `utilidades/numeros.py` usa un import relativo `.texto` porque se ejecuta dentro del paquete, y `programa.py` está fuera para que `python-curso` sea la raíz desde la que se resuelven los nombres.

#### Conceptos utilizados

- Paquete, módulo y archivo `__init__.py`.
- Reexportación de nombres y API pública del paquete.
- Imports absolutos y relativos.
- Efectos secundarios al importar y raíz de búsqueda de módulos.

#### Errores habituales

- Creer que `from utilidades import contar` busca automáticamente dentro de todos los módulos del paquete; no lo hace: solo mira lo definido o importado en `__init__.py`.
- Añadir `from .texto import *` a `__init__.py` para «que funcione todo»; contamina el espacio de nombres y oculta qué es API pública.
- Ejecutar el programa desde dentro de la carpeta del paquete y culpar al código del `ModuleNotFoundError`.
- Dejar `print` en `__init__.py` para depurar y olvidarlo; cualquier import del paquete imprime texto.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea en `python-curso` un paquete `texto` con esta estructura:

```text
python-curso/
├── texto/
│   ├── __init__.py
│   ├── limpieza.py
│   └── formato.py
└── prueba_texto.py
```

Requisitos:

1. `texto/limpieza.py` debe definir:
   - `limpiar(texto)`: devuelve el texto con los espacios repetidos convertidos en uno solo y sin espacios al principio ni al final.
   - `contar_palabras(texto)`: usa `limpiar` y devuelve cuántas palabras contiene el texto.
2. `texto/formato.py` debe definir:
   - `formatear_lista(elementos, separador=', ')`: si la lista está vacía devuelve `'ninguno'`; si no, devuelve los elementos ordenados alfabéticamente y unidos por el separador.
   - No debe importar `limpieza.py`; el módulo de formato no necesita saber cómo se limpia texto.
3. `texto/__init__.py` debe tener un docstring y reexportar solo `limpiar`.
4. `prueba_texto.py` debe importar `limpiar` desde el paquete, `formatear_lista` desde `texto.formato` y `contar_palabras` desde `texto.limpieza`, y mostrar exactamente:

   ```python
   print(limpiar('  Hola   mundo  '))
   print(contar_palabras('  Hola   mundo  '))
   print(formatear_lista(['python', 'modulos'], separador=' | '))
   print(formatear_lista([]))
   ```

**Pista:** los tres módulos del paquete tienen responsabilidades distintas; `formato.py` no necesita importar nada y `__init__.py` solo debe exponer `limpiar`, no todo el contenido de `limpieza.py`.

**Criterios de aceptación:**

- `python prueba_texto.py` imprime:

  ```text
  Hola mundo
  2
  modulos | python
  ninguno
  ```

- `python -c "from texto import limpiar; print(limpiar(' a  b '))"` (o un script equivalente) funciona e imprime `a b`.
- Importar `texto` no imprime nada.
- `from texto import contar_palabras` falla porque solo se reexporta `limpiar`; `from texto.limpieza import contar_palabras` funciona.
- `formato.py` no importa `limpieza.py` ni al revés.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

`texto/__init__.py`:

```python
"""Utilidades para limpiar y formatear texto."""

from .limpieza import limpiar
```

`texto/limpieza.py`:

```python
def limpiar(texto):
    return ' '.join(texto.split())


def contar_palabras(texto):
    return len(limpiar(texto).split())
```

`texto/formato.py`:

```python
def formatear_lista(elementos, separador=', '):
    if len(elementos) == 0:
        return 'ninguno'
    return separador.join(sorted(elementos))
```

`prueba_texto.py`:

```python
from texto import limpiar
from texto.formato import formatear_lista
from texto.limpieza import contar_palabras

print(limpiar('  Hola   mundo  '))
print(contar_palabras('  Hola   mundo  '))
print(formatear_lista(['python', 'modulos'], separador=' | '))
print(formatear_lista([]))
```

Salida:

```text
Hola mundo
2
modulos | python
ninguno
```

#### Por qué funciona

`limpieza.py` y `formato.py` son módulos independientes dentro del paquete: ninguno importa al otro porque realizan tareas distintas. `__init__.py` reexporta `limpiar` y permite importarla desde la raíz del paquete; `contar_palabras` queda disponible solo desde `texto.limpieza`, lo que mantiene una API pública pequeña y explícita. `prueba_texto.py` está fuera de la carpeta `texto`, así que `python prueba_texto.py` lanza el programa desde `python-curso` y Python encuentra el paquete sin problemas. `limpiar` reutiliza `split()` y `join()` para normalizar espacios; `formatear_lista` ordena una lista nueva con `sorted` y la une con el separador recibido.

#### Conceptos utilizados

- Paquete con módulos de responsabilidad única.
- `__init__.py` con docstring y reexportación selectiva.
- Imports absolutos desde un archivo raíz y relativos dentro del paquete.
- Funciones puras, `.split()`, `.join()`, `sorted` y f-strings.

#### Errores habituales

- Poner `from .limpieza import limpiar, contar_palabras` en el `__init__.py` y romper el criterio de reexportar solo `limpiar`; además, entonces `from texto import contar_palabras` no fallaría y la API sería más amplia de lo pedido.
- Hacer que `formato.py` importe `limpieza.py` sin necesitarlo, creando una dependencia que complica el mantenimiento.
- Escribir `texto.py` en lugar de crear la carpeta `texto/` con `__init__.py`, y confundir un módulo con un paquete.
- Ejecutar `python texto/limpieza.py` y no entender el error: el módulo no está pensado para lanzarse directamente.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Un script `gastos.py` calcula el resumen de unos gastos mensuales en un solo archivo:

```python
GASTOS = {'transporte': 45, 'comida': 120, 'ocio': 30}


def total_gastos(gastos):
    total = 0
    for importe in gastos.values():
        total = total + importe
    return total


def gasto_mayor(gastos):
    mayor = 0
    nombre_mayor = ''
    for nombre, importe in gastos.items():
        if importe > mayor:
            mayor = importe
            nombre_mayor = nombre
    return nombre_mayor, mayor


def resumen(gastos):
    total = total_gastos(gastos)
    nombre, importe = gasto_mayor(gastos)
    return f'Total: {total:.2f} € | Mayor: {nombre} ({importe:.2f} €)'


print(resumen(GASTOS))
```

Refactorízalo en el paquete `gastos` y un archivo raíz `main.py`, con esta estructura:

```text
python-curso/
├── gastos/
│   ├── __init__.py
│   ├── datos.py
│   ├── calculos.py
│   └── informe.py
└── main.py
```

Requisitos:

1. `gastos/datos.py` debe definir `gastos_iniciales()` que devuelva un diccionario nuevo con los mismos datos del script original. No debe importar nada del paquete.
2. `gastos/calculos.py` debe definir:
   - `total_gastos(gastos)`: suma los valores del diccionario.
   - `gasto_mayor(gastos)`: devuelve una tupla `(nombre, importe)` con el mayor gasto; si hay empate, se queda con el primero que encuentre. Si el diccionario está vacío, devuelve `('', 0)`.
   - No debe importar `informe.py` ni `datos.py`.
3. `gastos/informe.py` debe definir `resumen(gastos)`:
   - Si el diccionario está vacío, devuelve `'Sin gastos registrados'`.
   - En caso contrario, devuelve un texto con el formato `Total: 195.00 € | Mayor: comida (120.00 €)`.
   - Debe importar las funciones de cálculo desde `.calculos` con un import relativo.
4. `gastos/__init__.py` debe contener un docstring y reexportar `resumen`.
5. `main.py` debe importar `resumen` desde `gastos` y `gastos_iniciales` desde `gastos.datos`, y mostrar el resumen de los gastos iniciales dentro de un bloque `__main__`.

**Criterios de aceptación:**

- `python main.py` imprime:

  ```text
  Total: 195.00 € | Mayor: comida (120.00 €)
  ```

- Un script o `python -c` que haga `from gastos import resumen; print(resumen({'ocio': 30}))` imprime `Total: 30.00 € | Mayor: ocio (30.00 €)`.
- `resumen({})` devuelve `'Sin gastos registrados'`.
- `python -c "import gastos"` (o importar `gastos` desde otro archivo) no imprime nada.
- No hay importaciones circulares: `datos.py` no importa nada del paquete; `calculos.py` no importa `informe` ni `datos`; `informe.py` solo importa `.calculos`; `__init__.py` importa `.informe`; `main.py` importa del paquete y de `gastos.datos`.

**Pista:** `calculos.py` no necesita las constantes ni los datos: recibe el diccionario como parámetro y devuelve resultados. `informe.py` decide cómo se presenta el resultado y qué hacer cuando no hay gastos.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

`gastos/__init__.py`:

```python
"""Cálculo y presentación de gastos mensuales."""

from .informe import resumen
```

`gastos/datos.py`:

```python
def gastos_iniciales():
    return {'transporte': 45, 'comida': 120, 'ocio': 30}
```

`gastos/calculos.py`:

```python
def total_gastos(gastos):
    total = 0
    for importe in gastos.values():
        total = total + importe
    return total


def gasto_mayor(gastos):
    mayor = 0
    nombre_mayor = ''
    for nombre, importe in gastos.items():
        if importe > mayor:
            mayor = importe
            nombre_mayor = nombre
    return nombre_mayor, mayor
```

`gastos/informe.py`:

```python
from .calculos import gasto_mayor, total_gastos


def resumen(gastos):
    if len(gastos) == 0:
        return 'Sin gastos registrados'
    total = total_gastos(gastos)
    nombre, importe = gasto_mayor(gastos)
    return f'Total: {total:.2f} € | Mayor: {nombre} ({importe:.2f} €)'
```

`main.py`:

```python
from gastos import resumen
from gastos.datos import gastos_iniciales

if __name__ == '__main__':
    print(resumen(gastos_iniciales()))
```

Salida de `python main.py`:

```text
Total: 195.00 € | Mayor: comida (120.00 €)
```

#### Por qué funciona

La estructura separa tres responsabilidades: `datos.py` proporciona un diccionario nuevo cada vez que se llama a `gastos_iniciales()`, `calculos.py` opera sobre cualquier diccionario de gastos sin conocer los datos concretos ni la presentación, e `informe.py` compone el texto y gestiona el caso vacío. `gastos/informe.py` usa `from .calculos import ...` porque ambos módulos están en el mismo paquete. `__init__.py` reexporta `resumen` para que `main.py` pueda usar `from gastos import resumen`, y `main.py` importa `gastos_iniciales` de su submódulo porque no forma parte de la API reexportada. Las dependencias van en un solo sentido (`main` → `gastos` → `informe` → `calculos`; `main` → `datos`), sin ciclos. Como los cálculos y el resumen están en funciones y la impresión está protegida por `if __name__ == '__main__':`, importar el paquete no muestra nada.

#### Conceptos utilizados

- Paquete con módulos de datos, cálculo e informe.
- `__init__.py` como fachada que reexporta una función pública.
- Imports relativos entre módulos hermanos e imports absolutos desde el archivo raíz.
- Funciones puras, diccionarios, `.values()`, `.items()`, tuplas y formato con f-strings.

#### Errores habituales

- Dejar el `print(resumen(GASTOS))` de `main.py` en el nivel superior y hacer que importar `main` imprima el resumen; protégelo con el bloque `__main__`.
- Poner los gastos como variable global en `calculos.py` en lugar de recibirlos por parámetro, con lo que las funciones solo sirven para un diccionario concreto.
- Hacer que `informe.py` importe `gastos.datos` sin necesidad; los datos deben llegar por parámetro para que `resumen` funcione con cualquier diccionario.
- Olvidar el caso vacío: `resumen({})` imprimiría `Total: 0.00 € | Mayor:  (0.00 €)`, que no es el contrato pedido.
- Importar `from gastos import resumen` antes de reexportarlo en `__init__.py` y recibir un `ImportError`.
- Colocar `main.py` dentro de la carpeta `gastos` y ejecutarlo directamente; entonces el import del paquete ya no encuentra `gastos` desde la raíz.

</details>

### Ejercicio 4. Nivel 4 — Resolución

Un compañero ha organizado un paquete `circulos` con esta estructura:

```text
python-curso/
├── circulos/
│   ├── __init__.py
│   ├── calculos.py
│   ├── validacion.py
│   └── informe.py
└── main.py
```

Código actual:

`circulos/__init__.py`:

```python
from .informe import resumen_circulo
```

`circulos/calculos.py`:

```python
PI = 3.1416


def area_circulo(radio):
    return PI * radio * radio


def perimetro_circulo(radio):
    return 2 * PI * radio
```

`circulos/validacion.py`:

```python
from .informe import resumen_circulo


def validar_radio(radio):
    return radio > 0
```

`circulos/informe.py`:

```python
from .calculos import area_circulo, perimetro_circulo
from .validacion import validar_radio


def resumen_circulo(radio):
    area = area_circulo(radio)
    perimetro = perimetro_circulo(radio)
    return f'Radio {radio}: área {area:.2f}, perímetro {perimetro:.2f}'


print(resumen_circulo(1))
```

`main.py`:

```python
from circulos import resumen_circulo

print(resumen_circulo(3))
```

Al ejecutar `python main.py` aparece un error de importación circular. Cuando se elimina el import problemático, siguen apareciendo cosas inesperadas: se imprime un resultado de prueba al importar el paquete y no se validan los radios no positivos.

Corrige el paquete y `main.py` para que cumpla estos requisitos:

1. Elimina la importación innecesaria que provoca el ciclo. `validacion.py` no debe depender de `informe.py`; su única responsabilidad es validar el radio.
2. `resumen_circulo(radio)` debe devolver `'Radio no válido'` cuando `validar_radio(radio)` sea `False` (es decir, cuando el radio sea `0` o negativo). Para un radio válido mantiene el formato actual.
3. Quita el `print` del nivel superior de `informe.py`. Si quieres conservar una prueba directa del módulo, protégela con `if __name__ == '__main__':` para que no se ejecute al importar.
4. `main.py` debe imprimir el resumen de los radios `3`, `0` y `-2`, en ese orden.
5. Mantén la dirección de dependencias: `calculos.py` y `validacion.py` son módulos base sin dependencias del paquete; `informe.py` usa ambos; `__init__.py` expone `resumen_circulo`; `main.py` importa del paquete.

**Pista:** el ciclo está en una importación que no se usa dentro de la función; la validación no necesita saber cómo se formatea el resumen. Para el radio inválido, comprueba primero el resultado de `validar_radio(radio)` y devuelve el texto pedido antes de calcular área y perímetro.

**Criterios de aceptación:**

- `python main.py` imprime:

  ```text
  Radio 3: área 28.27, perímetro 18.85
  Radio no válido
  Radio no válido
  ```

- Un script o `python -c` con `from circulos import resumen_circulo; print(resumen_circulo(2))` imprime solo `Radio 2: área 12.57, perímetro 12.57`.
- Importar `circulos` desde otro archivo no imprime nada.
- `validacion.py` no importa nada del paquete; `calculos.py` no importa nada del paquete; `informe.py` importa `calculos` y `validacion`; no hay ciclos.
- Si conservas el bloque de prueba en `informe.py`, `python -m circulos.informe` desde `python-curso` imprime solo `Radio 1: área 3.14, perímetro 6.28`.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

`circulos/__init__.py` (sin cambios):

```python
from .informe import resumen_circulo
```

`circulos/calculos.py` (sin cambios):

```python
PI = 3.1416


def area_circulo(radio):
    return PI * radio * radio


def perimetro_circulo(radio):
    return 2 * PI * radio
```

`circulos/validacion.py` (sin el import circular):

```python
def validar_radio(radio):
    return radio > 0
```

`circulos/informe.py`:

```python
from .calculos import area_circulo, perimetro_circulo
from .validacion import validar_radio


def resumen_circulo(radio):
    if not validar_radio(radio):
        return 'Radio no válido'
    area = area_circulo(radio)
    perimetro = perimetro_circulo(radio)
    return f'Radio {radio}: área {area:.2f}, perímetro {perimetro:.2f}'


if __name__ == '__main__':
    print(resumen_circulo(1))
```

`main.py`:

```python
from circulos import resumen_circulo


def main():
    for radio in [3, 0, -2]:
        print(resumen_circulo(radio))


if __name__ == '__main__':
    main()
```

Salida de `python main.py`:

```text
Radio 3: área 28.27, perímetro 18.85
Radio no válido
Radio no válido
```

#### Por qué funciona

El ciclo se rompe eliminando `from .informe import resumen_circulo` de `validacion.py`: esa línea no se usaba y, además, obligaba a `informe` a cargar `validacion` cuando `informe` aún no había definido `resumen_circulo`. Las dependencias quedan en un solo sentido: `informe` importa `calculos` y `validacion`; `calculos` y `validacion` no dependen de nadie del paquete; `__init__.py` importa `informe`; `main.py` usa la API pública del paquete. Al importar `circulos`, `informe.py` solo define funciones y constantes, porque el `print` de prueba está dentro del bloque `__main__`. `resumen_circulo` valida antes de calcular: si `validar_radio(radio)` devuelve `False`, retorna `'Radio no válido'` y no intenta calcular área ni perímetro. Con radios positivos, `area_circulo` y `perimetro_circulo` usan `PI = 3.1416` y el formato `.2f` presenta dos decimales. Para radio `3`, `3.1416 * 9 = 28.2744` y `2 * 3.1416 * 3 = 18.8496`. Para radio `2`, `3.1416 * 4 = 12.5664` en ambas magnitudes.

#### Conceptos utilizados

- Detección y resolución de importaciones circulares.
- Dirección de dependencias entre capas de un paquete.
- `__init__.py`, `if __name__ == '__main__':` y `python -m`.
- Validación previa con retorno temprano y formato con f-strings.

#### Errores habituales

- Limitarse a reordenar los imports de `informe.py` para que «funcione» sin eliminar la dependencia circular; el problema volverá en cuanto crezca el paquete.
- Dejar `print(resumen_circulo(1))` en el nivel superior de `informe.py`, con lo que importar `circulos` imprime un resultado inesperado.
- Comprobar la validez después de calcular o dividir o multiplicar por un radio negativo; el contrato pide devolver `'Radio no válido'` antes.
- Usar `if not validar_radio(radio):` pero devolver `None` o una cadena vacía en lugar de `'Radio no válido'`.
- Poner el bucle de `main.py` en el nivel superior sin bloque `__main__` y conseguir que importar `main` imprima tres líneas.
- Escribir `from circulos import resumen_circulo` en `main.py` dentro del paquete (por ejemplo, `circulos/main.py`) y ejecutarlo directamente; el archivo principal debe estar fuera del paquete.

</details>

### Reto opcional

Crea un paquete `tienda` con un subpaquete `informes` y comprueba que sabes importar entre niveles:

```text
python-curso/
├── tienda/
│   ├── __init__.py
│   ├── precios.py
│   ├── descuentos.py
│   └── informes/
│       ├── __init__.py
│       └── resumen.py
└── ticket.py
```

Requisitos:

1. `tienda/__init__.py`: solo un docstring.
2. `tienda/precios.py`: `precio_con_iva(precio, iva=21)` devuelve `precio + precio * iva / 100`.
3. `tienda/descuentos.py`: `aplicar_descuento(precio, porcentaje)` devuelve `precio - precio * porcentaje / 100`.
4. `tienda/informes/__init__.py`: docstring y reexportación de `resumen_ticket` desde `.resumen`.
5. `tienda/informes/resumen.py`: importa `aplicar_descuento` y `precio_con_iva` desde sus módulos del paquete padre usando imports relativos con `..`. Define `resumen_ticket(precio_base, descuento=0, iva=21)`: primero aplica el descuento al precio base y después el IVA al resultado; devuelve un texto con el formato `Base: 100.00 € | Descuento: 10 % | Total: 108.90 €`. No debe imprimir nada.
6. `ticket.py` en la raíz: importa `resumen_ticket` desde `tienda.informes`, define `main()` y muestra los resúmenes de `(100, 10)` y `(50, 0, 10)` dentro de un bloque `__main__`.

**Criterios de aceptación:**

- `python ticket.py` imprime:

  ```text
  Base: 100.00 € | Descuento: 10 % | Total: 108.90 €
  Base: 50.00 € | Descuento: 0 % | Total: 55.00 €
  ```

- `python -c "from tienda.informes import resumen_ticket; print(resumen_ticket(200, 25))"` (o un script equivalente) imprime `Base: 200.00 € | Descuento: 25 % | Total: 181.50 €`.
- Importar `tienda` o `tienda.informes` no imprime nada.
- `precios.py` y `descuentos.py` no importan nada del paquete; `resumen.py` importa ambos con `..`; `informes/__init__.py` reexporta `resumen_ticket`; `ticket.py` está fuera del paquete y no hay ciclos.

**Pista:** en `resumen.py` estás un nivel por debajo de `tienda`, así que `..precios` apunta al módulo `precios` del paquete `tienda`. Calcula `con_descuento = aplicar_descuento(precio_base, descuento)` y después `final = precio_con_iva(con_descuento, iva)`.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

`tienda/__init__.py`:

```python
"""Paquete de precios, descuentos e informes de tienda."""
```

`tienda/precios.py`:

```python
def precio_con_iva(precio, iva=21):
    return precio + precio * iva / 100
```

`tienda/descuentos.py`:

```python
def aplicar_descuento(precio, porcentaje):
    return precio - precio * porcentaje / 100
```

`tienda/informes/__init__.py`:

```python
"""Informes de la tienda."""

from .resumen import resumen_ticket
```

`tienda/informes/resumen.py`:

```python
from ..descuentos import aplicar_descuento
from ..precios import precio_con_iva


def resumen_ticket(precio_base, descuento=0, iva=21):
    con_descuento = aplicar_descuento(precio_base, descuento)
    final = precio_con_iva(con_descuento, iva)
    return f'Base: {precio_base:.2f} € | Descuento: {descuento} % | Total: {final:.2f} €'
```

`ticket.py`:

```python
from tienda.informes import resumen_ticket


def main():
    print(resumen_ticket(100, 10))
    print(resumen_ticket(50, 0, 10))


if __name__ == '__main__':
    main()
```

Salida de `python ticket.py`:

```text
Base: 100.00 € | Descuento: 10 % | Total: 108.90 €
Base: 50.00 € | Descuento: 0 % | Total: 55.00 €
```

#### Por qué funciona

`tienda` es un paquete regular con dos módulos base independientes (`precios` y `descuentos`) y un subpaquete `informes`. El subpaquete se importa como `tienda.informes` y su `__init__.py` reexporta `resumen_ticket`, de modo que `ticket.py` no necesita conocer el módulo interno `resumen.py`. Dentro de `tienda/informes/resumen.py`, `..descuentos` y `..precios` suben un nivel desde `tienda.informes` hasta `tienda`, donde están esos módulos; por eso los imports relativos con dos puntos funcionan y los de un solo punto no encontrarían esos nombres. `precio_con_iva` y `aplicar_descuento` son independientes y no se importan entre sí, así que las dependencias no forman ciclos: `ticket` → `tienda.informes` → `tienda.informes.resumen` → `tienda.precios` y `tienda.descuentos`. Para `(100, 10)`: descuento `100 - 10 = 90`, IVA `90 + 18.9 = 108.90`. Para `(50, 0, 10)`: descuento `50`, IVA `50 + 5 = 55.00`. Para `(200, 25)`: descuento `150`, IVA al 21 % `150 + 31.5 = 181.50`.

#### Conceptos utilizados

- Paquete con subpaquete y archivos `__init__.py` en varios niveles.
- Imports relativos con `..` para acceder al paquete padre.
- Reexportación en el `__init__.py` del subpaquete.
- Funciones puras con parámetros por defecto y formato con f-strings.

#### Errores habituales

- Escribir `from .precios import precio_con_iva` en `resumen.py`: un solo punto apunta a `tienda.informes`, donde no existe `precios`, y se produce `ModuleNotFoundError`.
- Escribir `from tienda.precios import ...` en `resumen.py`: funciona si se ejecuta desde la raíz, pero el reto pide el import relativo con `..` para practicar el acceso al paquete padre.
- Calcular el IVA sobre el precio base en lugar de sobre el precio ya descontado y sumarlo al descuento: con `(100, 10)` daría `111.00 €` en vez de `108.90 €`. El IVA debe aplicarse al resultado de aplicar el descuento.
- Olvidar el `__init__.py` del subpaquete `informes` o no reexportar `resumen_ticket`, y fallar al hacer `from tienda.informes import resumen_ticket`.
- Poner `ticket.py` dentro de `tienda/informes` y ejecutarlo directamente con imports relativos o absolutos; el archivo de entrada debe estar en la raíz.

</details>

## Integración con el proyecto longitudinal

El gestor de tareas ya está separado en dos módulos, pero `tareas.py` sigue haciendo demasiadas cosas: guarda la lista inicial, crea y busca tareas, las formatea, las resume y hasta incluye una prueba de ejemplo. En esta lección se convierte en un paquete `gestor_tareas` con tres responsabilidades: almacenamiento, lógica e interfaz. El archivo `gestor.py` de la raíz queda como punto de entrada mínimo.

**Estructura final dentro de `python-curso`:**

```text
python-curso/
├── gestor_tareas/
│   ├── __init__.py
│   ├── almacenamiento.py
│   ├── logica.py
│   └── interfaz.py
└── gestor.py
```

Borra o renombra el `tareas.py` de la lección anterior para no dejar una copia antigua que confunda, y sustituye el `gestor.py` anterior por el que se muestra al final.

**Archivo `gestor_tareas/__init__.py`:**

```python
"""Paquete del gestor de tareas en memoria."""
```

**Archivo `gestor_tareas/almacenamiento.py`:**

```python
def tareas_iniciales():
    return [
        {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
        {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
    ]


def siguiente_id(tareas):
    mayor = 0
    for tarea in tareas:
        if tarea['id'] > mayor:
            mayor = tarea['id']
    return mayor + 1


def buscar_por_id(tareas, id_buscado):
    por_id = {tarea['id']: tarea for tarea in tareas}
    return por_id.get(id_buscado)


def agregar_tarea(tareas, tarea):
    tareas.append(tarea)
    return tarea


def eliminar_tarea(tareas, id_buscado):
    tarea = buscar_por_id(tareas, id_buscado)
    if tarea is None:
        return False
    tareas.remove(tarea)
    return True
```

**Archivo `gestor_tareas/logica.py`:**

```python
from gestor_tareas.almacenamiento import buscar_por_id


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
```

**Archivo `gestor_tareas/interfaz.py`:**

```python
from gestor_tareas import almacenamiento, logica


def pedir_tarea(lista):
    texto_id = input('Id de la tarea: ').strip()
    if not texto_id.isdigit():
        print('El id debe ser un número entero.')
        return None
    tarea = almacenamiento.buscar_por_id(lista, int(texto_id))
    if tarea is None:
        print('Tarea no encontrada.')
    return tarea


def iniciar():
    lista = almacenamiento.tareas_iniciales()
    siguiente_id = almacenamiento.siguiente_id(lista)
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
                nueva = logica.crear_tarea(siguiente_id, titulo, texto)
                almacenamiento.agregar_tarea(lista, nueva)
                print(f"Añadida con id {siguiente_id}: {titulo}")
                siguiente_id = siguiente_id + 1
        elif opcion == '2':
            if len(lista) == 0:
                print('No hay tareas.')
            else:
                ordenadas = logica.ordenar_tareas(lista, lambda tarea: tarea['titulo'].lower())
                for tarea in ordenadas:
                    print(logica.formatear_tarea(tarea))
        elif opcion == '3':
            texto = input('Texto a buscar: ')
            encontradas = logica.buscar_por_texto(lista, texto)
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
                    logica.editar_titulo(lista, tarea['id'], nuevo)
                    print('Título actualizado.')
        elif opcion == '5':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                estado = logica.alternar_hecha(lista, tarea['id'])
                texto_estado = 'hecha' if estado else 'pendiente'
                print(f"Ahora está {texto_estado}: {tarea['titulo']}")
        elif opcion == '6':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                etiqueta = input('Etiqueta: ').strip().lower()
                if logica.agregar_etiqueta(lista, tarea['id'], etiqueta):
                    print(f'Añadida la etiqueta: {etiqueta}')
                else:
                    print('La etiqueta no puede estar vacía.')
        elif opcion == '7':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                etiqueta = input('Etiqueta a quitar: ').strip().lower()
                if logica.quitar_etiqueta(lista, tarea['id'], etiqueta):
                    print(f'Quitada la etiqueta: {etiqueta}')
                else:
                    print('Esa etiqueta no está en la tarea.')
        elif opcion == '8':
            tarea = pedir_tarea(lista)
            if tarea is not None:
                almacenamiento.eliminar_tarea(lista, tarea['id'])
                print(f"Eliminada: {tarea['titulo']}")
        elif opcion == '9':
            resumen = logica.resumen_tareas(lista)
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

**Archivo `gestor.py` en `python-curso`:**

```python
from gestor_tareas.interfaz import iniciar


if __name__ == '__main__':
    iniciar()
```

Observa las decisiones del reparto:

- `almacenamiento.py` es la única capa que conoce la forma exacta de la lista y cómo se modifica. `tareas_iniciales()` devuelve una lista y unos diccionarios nuevos en cada llamada, de modo que modificar una lista en una ejecución no contamina la siguiente. `siguiente_id(tareas)` calcula el siguiente identificador libre recorriendo los ids existentes, sin depender de una variable global del programa. `agregar_tarea` y `eliminar_tarea` encapsulan las modificaciones de la lista; `buscar_por_id` se queda aquí porque las demás capas lo necesitan.
- `logica.py` importa solo `buscar_por_id` del almacenamiento con un import absoluto. Sus funciones no piden datos ni imprimen: crean, editan, etiquetan, formatean, resumen, filtran y ordenan. Todo lo que sabe de reglas de negocio vive aquí.
- `interfaz.py` importa los módulos `almacenamiento` y `logica` del paquete y se encarga de la conversación con la persona: menú, `input`, validaciones de entrada y mensajes. Al crear una tarea pide el identificador a `almacenamiento.siguiente_id(lista)` y luego lo incrementa; al añadir o eliminar llama al almacenamiento; al editar, marcar, etiquetar, ordenar o resumir llama a la lógica. Los mensajes y el comportamiento son los mismos que en la lección anterior.
- `__init__.py` contiene solo un docstring. Si reexportara `iniciar` desde `.interfaz`, cualquier import de un submódulo como `gestor_tareas.almacenamiento` cargaría también la interfaz y sus imports; en un paquete con capas es mejor que cada módulo se importe explícitamente. En paquetes pequeños de funciones puras, como `conversiones`, reexportar la función pública en `__init__.py` es cómodo y seguro.
- `gestor.py` queda en la raíz, fuera del paquete, como punto de entrada. Solo importa `iniciar` y lo llama si el archivo se ejecuta directamente. Así `python gestor.py` sigue funcionando igual que antes, y además `python -m gestor_tareas.interfaz` funciona desde `python-curso` porque `interfaz.py` tiene su propio bloque `__main__`.
- Las dependencias van en un solo sentido: `gestor.py` → `interfaz.py` → `logica.py` → `almacenamiento.py`, y `interfaz.py` también usa `almacenamiento.py` directamente. Ningún módulo inferior importa a uno superior y no hay ciclos.

**Comprobación del programa completo:** ejecuta `python gestor.py` desde `python-curso`. Una sesión de ejemplo (las líneas `Opción:`, `Título:` y similares muestran lo que escribe el usuario) es:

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
Opción: 9
Total: 3 | Hechas: 1 | Pendientes: 2
Etiquetas: ['casa', 'estudio', 'python', 'servicios']
Pendientes: ['Comprar leche', 'Pagar la luz']
--- Gestor de tareas ---
1. Añadir | 2. Listar | 3. Buscar | 4. Editar título | 5. Marcar/desmarcar
6. Añadir etiqueta | 7. Quitar etiqueta | 8. Eliminar | 9. Resumen | fin. Salir
Opción: fin
Gestor cerrado.
```

**Comprobación de que la lógica no depende de la interfaz:** crea temporalmente `prueba_logica.py` en `python-curso` con:

```python
from gestor_tareas import almacenamiento, logica

tareas = almacenamiento.tareas_iniciales()
print(logica.resumen_tareas(tareas))
print(logica.formatear_tarea(tareas[0]))
```

Al ejecutarlo con `python prueba_logica.py` no debe abrirse ningún menú. La salida esperada es:

```text
{'total': 2, 'hechas': 1, 'pendientes': 1, 'etiquetas': ['casa', 'estudio', 'python'], 'titulos_pendientes': ['Comprar leche']}
1. Comprar leche - pendiente [casa]
```

También puedes probar `python -m gestor_tareas.interfaz` desde `python-curso`: verás el mismo menú que con `python gestor.py`. En cambio, `python gestor_tareas/interfaz.py` falla con `ModuleNotFoundError: No module named 'gestor_tareas'`, porque el módulo se lanzó directamente y la raíz del proyecto no está en la ruta de búsqueda. Esa es la forma incorrecta; usa siempre `python gestor.py` o `python -m gestor_tareas.interfaz` desde la raíz.

Con esta división, el proyecto queda preparado para crecer: las próximas lecciones podrán añadir persistencia en un módulo de almacenamiento distinto, más reglas en la lógica o nuevas opciones en la interfaz sin mezclar responsabilidades.

## Resumen

Ideas clave:

- Un paquete es una carpeta con módulos y un `__init__.py`; los módulos se importan con la ruta separada por puntos (`paquete.modulo`).
- `__init__.py` se ejecuta al importar el paquete o cualquiera de sus módulos: úsalo para documentar y reexportar una API pública pequeña, nunca para imprimir o pedir datos.
- Los imports absolutos muestran la ruta completa y son la opción recomendada por defecto; los relativos (`.` y `..`) son válidos dentro de un paquete y necesitan ejecutarse como paquete (`python -m` o desde un archivo raíz).
- Los módulos de un paquete no se ejecutan directamente: el archivo de entrada se queda fuera del paquete y la ejecución se hace desde la carpeta que contiene el paquete.
- Cada módulo debe tener una responsabilidad clara y las dependencias deben ir en un solo sentido, de la interfaz hacia la lógica y el almacenamiento, para evitar importaciones circulares.
- Reexportar en `__init__.py` es una decisión deliberada de API pública; en paquetes con capas es más seguro mantenerlo mínimo.

Comprueba que puedes:

- Crear un paquete con varios módulos, importarlo con imports absolutos y relativos, y reexportar una función pública.
- Ejecutar un módulo interno con `python -m` y explicar por qué ejecutarlo directamente falla.
- Distinguir un `ModuleNotFoundError`, un `ImportError` de nombre y un `ImportError` por import relativo o circular.
- Dividir un programa en capas de almacenamiento, lógica e interfaz sin que las dependencias apunten hacia arriba.

## Mini-proyecto: conversor de unidades en un paquete

Organiza un conversor de unidades en el paquete `conversiones`, con un archivo principal `main.py` en la raíz de `python-curso`. La estructura debe ser:

```text
python-curso/
├── conversiones/
│   ├── __init__.py
│   ├── temperatura.py
│   ├── longitud.py
│   └── informe.py
└── main.py
```

Requisitos:

1. `conversiones/__init__.py`: docstring y reexportación de `resumen_viaje` desde `.informe`; no debe exponer otras funciones ni imprimir nada.
2. `conversiones/longitud.py`:
   - `km_a_millas(km)`: devuelve `km * 0.621371`.
   - `formatear_longitud(km)`: devuelve `f'{km} km = {km_a_millas(km):.2f} millas'`.
3. `conversiones/temperatura.py`:
   - `celsius_a_fahrenheit(celsius)`: devuelve `celsius * 9 / 5 + 32`.
   - `formatear_temperatura(celsius)`: devuelve `f'{celsius} °C = {celsius_a_fahrenheit(celsius):.1f} °F'`.
4. `conversiones/informe.py`: importa `formatear_longitud` desde `.longitud` y `formatear_temperatura` desde `.temperatura`; define `resumen_viaje(km, celsius)` devolviendo `f'{formatear_longitud(km)}; {formatear_temperatura(celsius)}'`.
5. `main.py`: importa `resumen_viaje` desde `conversiones` y muestra `resumen_viaje(120, 20)` y `resumen_viaje(5, 0)` dentro de un bloque `__main__`.

**Criterios de aceptación:**

- `python main.py` desde `python-curso` imprime:

  ```text
  120 km = 74.56 millas; 20 °C = 68.0 °F
  5 km = 3.11 millas; 0 °C = 32.0 °F
  ```

- `python -c "import conversiones"` (o importar `conversiones` desde otro archivo) no imprime nada.
- `python -c "from conversiones import resumen_viaje; print(resumen_viaje(120, 20))"` imprime solo `120 km = 74.56 millas; 20 °C = 68.0 °F`.
- `from conversiones.temperatura import celsius_a_fahrenheit` funciona y `celsius_a_fahrenheit(20)` devuelve `68.0`.
- `__init__.py` expone solo `resumen_viaje`; las funciones concretas se importan de su módulo correspondiente (`from conversiones.longitud import km_a_millas`, etc.).
- `longitud.py` y `temperatura.py` no importan nada del paquete; `informe.py` importa `.longitud` y `.temperatura`; `__init__.py` importa `.informe`; `main.py` está fuera del paquete y usa la API pública. No hay ciclos.
- `main.py` está en `python-curso` y se ejecuta desde esa carpeta; no se lanza ningún módulo interno directamente.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

`conversiones/__init__.py`:

```python
"""Conversiones de longitud y temperatura."""

from .informe import resumen_viaje
```

`conversiones/longitud.py`:

```python
def km_a_millas(km):
    return km * 0.621371


def formatear_longitud(km):
    return f'{km} km = {km_a_millas(km):.2f} millas'
```

`conversiones/temperatura.py`:

```python
def celsius_a_fahrenheit(celsius):
    return celsius * 9 / 5 + 32


def formatear_temperatura(celsius):
    return f'{celsius} °C = {celsius_a_fahrenheit(celsius):.1f} °F'
```

`conversiones/informe.py`:

```python
from .longitud import formatear_longitud
from .temperatura import formatear_temperatura


def resumen_viaje(km, celsius):
    return f'{formatear_longitud(km)}; {formatear_temperatura(celsius)}'
```

`main.py`:

```python
from conversiones import resumen_viaje

if __name__ == '__main__':
    print(resumen_viaje(120, 20))
    print(resumen_viaje(5, 0))
```

Salida de `python main.py`:

```text
120 km = 74.56 millas; 20 °C = 68.0 °F
5 km = 3.11 millas; 0 °C = 32.0 °F
```

#### Por qué funciona

El paquete agrupa dos módulos de conversión independientes y un módulo de informe que los combina. `longitud.py` y `temperatura.py` solo definen funciones puras: no dependen de otros módulos del paquete ni de `main.py`. `informe.py` usa imports relativos `.longitud` y `.temperatura` porque ambos módulos son hermanos suyos dentro de `conversiones`. `__init__.py` reexporta únicamente `resumen_viaje`, de modo que `from conversiones import resumen_viaje` funciona y la API pública del paquete es pequeña; `__init__.py` ejecuta `.informe`, que a su vez carga `.longitud` y `.temperatura`, pero ninguno imprime nada al cargarse. `main.py` está en la raíz, fuera del paquete, así que `python main.py` desde `python-curso` encuentra `conversiones` y no ejecuta nada hasta llegar a su bloque `__main__`. Las conversiones son: `120 * 0.621371 = 74.56452` millas, que con dos decimales es `74.56`; `5 * 0.621371 = 3.106855`, que es `3.11`; `20 * 9 / 5 + 32 = 68.0`; `0 * 9 / 5 + 32 = 32.0`.

#### Conceptos utilizados

- Paquete con módulos independientes y un módulo de composición.
- `__init__.py` con docstring y reexportación de la API pública.
- Imports relativos entre módulos hermanos e import absoluto desde la raíz.
- Bloque `if __name__ == '__main__':`, funciones puras y formato con f-strings.

#### Errores habituales

- Poner `print` en el nivel superior de `informe.py` o de `__init__.py` y conseguir que `import conversiones` muestre texto.
- Escribir `from conversiones.informe import resumen_viaje` en `main.py` cuando la API pública ya está reexportada; funciona, pero se pierde la ventaja de reexportar. También es válido si se hace de forma coherente, pero aquí se pide `from conversiones import resumen_viaje`.
- Usar `from longitud import formatear_longitud` en `informe.py`: un import absoluto sin el nombre del paquete busca `longitud` como módulo de nivel superior y falla cuando `conversiones` es un paquete. Debe ser `from .longitud import ...` o `from conversiones.longitud import ...`.
- Colocar `main.py` dentro de `conversiones/` y ejecutarlo directamente; entonces los imports absolutos del paquete no lo encuentran desde la raíz.
- Redondear antes de tiempo con `round` y perder precisión: el formato `.2f` y `.1f` ya redondea al mostrar; calcula con el valor completo y formatea solo al construir el texto.
- Olvidar el espacio antes de `°C` o escribir el formato sin decimales (`68 °F` en lugar de `68.0 °F`) y no coincidir con el contrato.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `python main.py`, `python prueba_texto.py`, `python ticket.py` y `python gestor.py` desde `python-curso`; comprueba que las salidas coinciden con las esperadas y que importar los paquetes no imprime nada.
2. Explica con tus palabras qué es un paquete, para qué sirve `__init__.py` y cuándo reexportarías un nombre. Describe también la diferencia entre `from geometria import resumen_rectangulo` y `from geometria.areas import area_rectangulo`, y por qué ejecutar `python geometria/informe.py` falla mientras que `python -m geometria.informe` funciona.
3. Dibuja las dependencias de `gestor_tareas` y de `tienda` y comprueba que no hay flechas de ida y vuelta. Compara tu solución del mini-proyecto con la oculta y anota si pusiste código ejecutable en `__init__.py`, si usaste mal los puntos de un import relativo o si creaste una dependencia circular.

Criterios de revisión: paquetes con responsabilidades claras, `__init__.py` ligero y con reexportaciones deliberadas, imports coherentes y sin ciclos, ejecución desde la raíz y salidas idénticas a las esperadas.

**Estado:** lección «Paquetes y organización», pendiente de autoevaluación. Unidad «Funciones y diseño modular» completada; siguiente lección: «Clases de errores».

## Recursos

- [Packages](https://docs.python.org/3/tutorial/modules.html#packages): explica la estructura de paquetes, `__init__.py`, reexportaciones e imports relativos.
- [The import system](https://docs.python.org/3/reference/import.html): referencia completa sobre cómo Python encuentra y carga paquetes y módulos, incluidos los paquetes regulares y de espacio de nombres.
- [The `__main__` module](https://docs.python.org/3/library/__main__.html#module-__main__): explica el bloque `if __name__ == '__main__':` y la ejecución de módulos con `-m`.
- [PEP 8 — Imports](https://peps.python.org/pep-0008/#imports): convenciones de estilo para imports absolutos, relativos, agrupación y ubicación.
- [PEP 420 — Implicit Namespace Packages](https://peps.python.org/pep-0420/): documentación oficial de los paquetes de espacio de nombres.


# Quiz


## 1. Estructura del Proyecto

* `complejos.l`: Archivo fuente de Lex con las definiciones de los tokens y expresiones regulares.
* `test.txt`: Archivo de pruebas con casos de éxito y error.

## 2. Expresiones Regulares Definidas

El analizador utiliza las siguientes reglas para validar la entrada:

| Componente | Expresión Regular | Descripción |
| --- | --- | --- |
| **Dígito** | `[0-9]` | Cualquier número del 0 al 9. |
| **Número** | `{INT}(\.{INT})?` | Enteros o decimales (ej. `3`, `3.5`). |
| **Complejo** | `{SIGN}{NUM}[+-]{NUM}[ij]` | Estructura completa con parte real e imaginaria. |

## 3. Instrucciones de Uso

### Requisitos previos

Asegúrate de tener instalados `flex` y un compilador de C (`gcc` o `cc`).

### Compilación y Ejecución

Para compilar y probar el programa con el archivo de test, ejecuta el siguiente comando en tu terminal:

```bash
lex complejos.l && cc lex.yy.c -lfl && ./a.out < test.txt

```

### Comandos Individuales

Si prefieres realizar el proceso paso a paso:

1. **Generar el código C:** `lex complejos.l`
2. **Compilar:** `cc lex.yy.c -lfl`
3. **Ejecutar:** `./a.out < test.txt`

## 4. Ejemplos de Validación

### Casos Aceptados (ACEPTA)

* `3+2i`
* `-2.5+3i`
* `1.5-4.2j`

### Casos Rechazados (NO ACEPTA)

* `3.5e-10` (Notación científica no soportada).
* `2i` (Falta la parte real).
* `abc` (Texto no numérico).

---


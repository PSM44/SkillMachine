---
name: ejecucion-de-scripts
description: "Entrega y ejecuta scripts de forma controlada por el humano, con salida final parseable. Usala cuando la IA deba producir un ejecutable en PowerShell, Bash, Python o Node, cuando un script sea largo para pegar en la terminal, o cuando haya que devolver evidencia de una corrida. No la uses para comandos sueltos de lectura ni para decidir que modelo usar."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/SKILL.HUMAN_CONTROLLED_SCRIPT_EXECUTION.txt; 16_SOURCES/SKILLS/01.SKILLS/SKILL.SCRIPT_OUTPUT_AI_TAIL_CONTRACT.txt; 16_SOURCES/SKILLS/01.SKILLS/SKILL.POWERSHELL.INTERACTIVE_SAFETY.txt; 16_SOURCES/SKILLS/01.SKILLS/28.SKILL.BASH.WSL2.txt"
  controles: "16_SOURCES/GRC/01.CONTROLS/GRC.CROSS_RUNTIME_EXECUTION_CONTRACT.txt; 16_SOURCES/GRC/01.CONTROLS/GRC.SCRIPT_EXECUTION_STAGING.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Ejecucion de scripts

## Contrato

**Cuando aplica.** La IA entrega algo ejecutable, o un script es demasiado largo para pegarlo a mano, o hace falta evidencia de la corrida.

**Cuando no aplica.** Un comando corto de lectura. La eleccion de modelo o de herramienta.

**Como.**
1. Declarar antes de entregar: runtime, shell, ruta temporal del proyecto, si corre desde cualquier ubicacion, y si toca el repositorio.
2. Escribir el script en la carpeta temporal, nunca pegarlo entero en la terminal interactiva.
3. Pasar la compuerta de sintaxis antes de ejecutar. Si no parsea, no se ejecuta.
4. El humano lo corre con el comando exacto entregado.
5. El script termina imprimiendo un bloque final de estado, con cinco lineas en blanco antes. Cinco es lo que imprime `New-AiTail` y lo que exige su prueba J2, asi que es lo unico que hoy pasa las comprobaciones. Aviso: los textos canonicos se contradicen entre si, piden seis en la prosa y cinco en la lista de reglas, y esa contradiccion sigue abierta hasta que Pablo elija un numero. Ver `PROPUESTAS.md`, A-004. [sin medir: A-004, B-022]
6. El humano devuelve ese bloque, no el log completo.

**Cuando termina.** Cuando el bloque final existe y declara estado, bloqueo, rama, HEAD, si hubo cambios y cual es la siguiente accion. Un script sin ese bloque no esta terminado.

**Permitido.** Escribir en la carpeta temporal. Leer el repositorio. Informar con rutas y hashes.

**Prohibido.**
- Declarar exito sin verificar la salida y el estado final. En su lugar, declarar el fallo con su causa.
- Confirmar, publicar o construir dentro de un script sin autorizacion explicita.
- Payloads largos dentro de here-strings. En su lugar, listas de lineas.
- Pedir que se suban logs crudos. En su lugar, consolidar la evidencia en un archivo.

**Por que.** Los scripts largos pegados a mano fallan por comillas, truncado y expansion temprana de variables, y un exito declarado sin evidencia cuesta mas que un fallo declarado a tiempo.

## Detalle

El contrato del bloque final esta en `16_SOURCES/SKILLS/01.SKILLS/SKILL.SCRIPT_OUTPUT_AI_TAIL_CONTRACT.txt` y su control en `16_SOURCES/GRC/01.CONTROLS/CONTROL.SCRIPT_OUTPUT_AI_TAIL.txt`.
Las trampas concretas de PowerShell, en `16_SOURCES/SKILLS/01.SKILLS/SKILL.POWERSHELL.INTERACTIVE_SAFETY.txt`.
Rutas, saltos de linea y entorno en WSL2, en `16_SOURCES/SKILLS/01.SKILLS/28.SKILL.BASH.WSL2.txt`.

## Nota para Pablo

Este es el tema con mas material acumulado y mas repetido: cuatro skills y tres controles decian partes de lo mismo. Aca quedo un contrato unico y el detalle sigue donde estaba.

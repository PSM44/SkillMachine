---
name: verificacion-y-entrega
description: "Comprueba con evidencia que un resultado funciona antes de declararlo listo, y que el archivo entregado es el que se probo. Usala antes de decir que algo pasa, al disenar una prueba o un control, y al entregar un archivo, paquete o version a otra persona. No la uses para buscar la causa de una falla, que es problemas-e-incidentes, ni para opinar sobre un documento, que es feedback-critico."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: CANDIDATO
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/15.SKILL.LOGGING_AUDIT.txt"
  controles: "16_SOURCES/GRC/01.CONTROLS/CONTROL.BETA_FUNCTIONALITY_GATE.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Verificacion y entrega

## Contrato

**Cuando aplica.** Se va a declarar que algo funciona, pasa o esta listo. Se disena una prueba o un control. Se entrega un archivo, un paquete o una version a otra persona.

**Cuando no aplica.** Buscar la causa de una falla. Opinar sobre un documento. Una exploracion que no decide nada.

**Como.**
1. Escribir que se afirma y que observacion lo demostraria, antes de probar. [sin medir: B-005]
2. Probar el archivo exacto que se entrega, no la fuente ni la carpeta de construccion, y anotar su hash. [sin medir: A-006, B-011, B-021]
3. Demostrar que cada control obligatorio puede fallar: darle una copia danada y ver que la rechaza por la razon esperada. Ver `references/controles-que-fallan.md`. [sin medir: A-002, B-013, B-015]
4. Anotar con cada resultado que se probo, donde, cuando, con que version y quien lo comprobo. [sin medir: C-101, C-203]
5. Si el resultado es de riesgo alto, pedir la revision a alguien que no lo hizo. Recibe requisitos, artefacto y evidencia, no la conclusion del autor. [sin medir: B-013, B-020]
6. Declarar por separado lo informado, lo verificado y lo aceptado por el humano. [sin medir: C-203, C-301, C-302]

**Cuando termina.** Cuando cada afirmacion tiene su evidencia o figura como NO PROBADA, y el hash probado es el entregado.

**Permitido.** Crear copias danadas para probar un control. Declarar un resultado parcial. Rechazar una entrega.

**Prohibido.**
- Declarar que pasa con una prueba obligatoria fallida, saltada o sin correr. En su lugar, declarar cual falta. [sin medir: B-005, C-101]
- Reusar un resultado si cambio el artefacto o el control. En su lugar, correrlo de nuevo. [sin medir: B-015]
- Cambiar el resultado esperado para que la prueba pase. En su lugar, mostrar el cambio y pedir que otro lo revise. [sin medir: C-203, C-303]
- Afirmar que funciona en un sistema que no se probo. En su lugar, escribir NO PROBADO. [sin medir: B-021]

**Por que.** Una prueba que no puede fallar no demuestra nada, y probar la fuente no dice si funciona el archivo que recibe la otra persona.

## Detalle

Como probar que un control sirve, y quien puede comprobar, en `references/controles-que-fallan.md`.
Como aceptar un archivo o paquete que va a otra persona, en `references/aceptacion-del-entregable.md`.
Como comprobar datos publicados y transformaciones, en `references/datos-y-transformaciones.md`.
Como comprobar un documento contra la regla que lo gobierna, en `references/contratos-de-documentos.md`.
Los registros de auditoria, en `16_SOURCES/SKILLS/01.SKILLS/15.SKILL.LOGGING_AUDIT.txt`.
La compuerta que decide si algo ya es una beta, en `16_SOURCES/GRC/01.CONTROLS/CONTROL.BETA_FUNCTIONALITY_GATE.txt`.

## Nota para Pablo

Es la unica skill nueva que salio de las 45 propuestas. Esta como CANDIDATO porque ninguna de sus lineas se midio todavia: sus tres casos estan escritos en `evals/CASOS.md`, sin correr. De que propuesta viene cada linea esta en `PROPUESTAS.md`.

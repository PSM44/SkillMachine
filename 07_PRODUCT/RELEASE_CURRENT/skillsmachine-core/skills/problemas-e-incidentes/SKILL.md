---
name: problemas-e-incidentes
description: "Ataca un problema con metodo y registra lo aprendido, en vez de probar cambios al azar. Usala cuando algo falla, cuando un arreglo no funciona a la primera, y cuando el mismo error se repite. No la uses para feedback sobre un documento ni para decidir si una idea entra al alcance."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/08.SKILL.PROBLEM_TROUBLE_INCIDENTS.txt; 16_SOURCES/SKILLS/01.SKILLS/15.SKILL.LOGGING_AUDIT.txt"
  controles: "16_SOURCES/GRC/01.CONTROLS/GRC.AI_CODE_AGENT_SEQUENTIAL_WORKFLOW.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Problemas e incidentes

## Contrato

**Cuando aplica.** Algo falla. Un arreglo no resulto. Un error se repite entre sesiones.

**Cuando no aplica.** Revisar un documento o un plan, que es feedback-critico. Clasificar una idea nueva, que es mejora-de-skills.

**Como.**
1. Escribir el sintoma observado y como se reproduce, antes de tocar nada.
2. Formular una sola hipotesis y probarla con un solo cambio.
3. Si falla, registrar el intento y volver al paso dos. Nunca dos cambios a la vez.
4. A la segunda falla equivalente, cambiar de hipotesis, de ruta o de herramienta. Ver `references/ejecucion-eficaz.md`. [sin medir: B-009, C-302, C-303]
5. A la tercera falla equivalente, detenerse y escalar al humano con lo probado y lo descartado.
6. Al resolver, registrar causa, arreglo y que lo habria evitado.

**Cuando termina.** Cuando el sintoma no se reproduce y queda registrada la causa, o cuando se escalo con el detalle de los tres intentos.

**Permitido.** Reproducir, aislar, registrar, escalar.

**Prohibido.**
- Cambiar varias cosas a la vez para ver cual resulta. En su lugar, un cambio por intento.
- Declarar resuelto sin reproducir el caso original.
- Un cuarto intento equivalente sin autorizacion humana.
- Silenciar, saltar o deshabilitar una prueba para que pase. En su lugar, arreglar la causa.
- Repetir la misma llamada con los mismos argumentos despues de que fallo. En su lugar, clasificar la falla y cambiar una sola variable. [sin medir: C-303]

**Por que.** El metodo de prueba y error multiple pierde el contexto, impide aprender y hace que el mismo error vuelva cada cierto tiempo.

## Detalle

El registro de problemas, la severidad y las trampas concretas estan en `16_SOURCES/SKILLS/01.SKILLS/08.SKILL.PROBLEM_TROUBLE_INCIDENTS.txt`.
Que mirar segun el tipo de falla y como no repetir trabajo, en `references/ejecucion-eficaz.md`.
Los identificadores correlacionables para seguir un caso entre corridas, en `16_SOURCES/SKILLS/01.SKILLS/15.SKILL.LOGGING_AUDIT.txt`.

## Nota para Pablo

La regla de las tres fallas estaba en dos lugares con numeros iguales pero duenos distintos. Aca el dueno es esta skill, y la secuencia de ejecucion la cita en vez de repetirla.

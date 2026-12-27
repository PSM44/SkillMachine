---
name: continuidad-de-sesion
description: "Abre, continua y cierra sesiones de trabajo sin perder contexto entre una y otra. Usala al retomar un proyecto en frio, al terminar una sesion, y cuando haya que dejar o leer el estado para quien siga. No la uses para dar de alta un proyecto nuevo ni para reconstruir el historial de chats."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/10.SKILL.BATON.txt; 16_SOURCES/SKILLS/01.SKILLS/22.SKILL.PROJECT_LIFECYCLE_POLICY.txt; 03_CONTINUITY/BATON/00.0_BATON_SKILLMACHINE.txt"
  controles: "16_SOURCES/GRC/01.CONTROLS/GRC.SESSION_CLOSE_DIRTY_SCOPE_CONTROL.txt; 16_SOURCES/GRC/01.CONTROLS/GRC.PROJECT_CONTEXT_IDENTITY.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Continuidad de sesion

## Contrato

**Cuando aplica.** Arranque en frio sin contexto previo. Cierre de sesion. Traspaso a otra sesion, modelo o persona.

**Cuando no aplica.** Nacimiento de un proyecto. El historial de conversaciones, que no es autoridad y no se carga.

**Como.**
1. En frio, leer el BATON y nada mas. Es el unico arranque.
2. Validar identidad antes de tocar nada: proyecto de la conversacion, root operativo, rama, HEAD y tarea activa deben coincidir. Contrastar lo informado con el estado real, tambien los procesos, antes de seguir. [sin medir: B-003, C-103, C-301]
3. Trabajar.
4. Al cerrar, actualizar el BATON, anotar candidatos de mejora y registrar lo que quedo pendiente con su condicion de desbloqueo.
5. Declarar por separado si hubo commit y si hubo push. Uno no implica el otro.
6. Antes de cerrar, comprobar que los procesos propios terminaron y que todos los registros dicen lo mismo. Ver `references/traspaso-y-cierre.md`. [sin medir: B-019]

**Cuando termina.** Cuando el BATON refleja el estado real y el cierre declara su resultado: cerrado, cerrado con revision pendiente, o bloqueado con su causa.

**Permitido.** Leer y actualizar el BATON. Anotar candidatos. Declarar bloqueos.

**Prohibido.**
- Cerrar como limpio con el worktree sucio fuera del alcance declarado. En su lugar, declarar revision pendiente.
- Recrear un archivo de identidad paralelo al documento HUMAN. Quedo retirado y no vuelve.
- Cargar el historial de conversaciones para reconstruir contexto. En su lugar, el BATON.
- Mezclar identidades de proyectos distintos en un mismo cierre.
- Dar por terminado un proceso interrumpido. En su lugar, buscar su resultado o declararlo desconocido. [sin medir: B-003]
- Que quien ejecuta edite sin encargo los documentos de autoridad del humano, o apruebe su propia propuesta. En su lugar, dejar un borrador para decidir. [sin medir: B-001]

**Por que.** Un cierre que miente sobre el estado cuesta la sesion siguiente completa, y el arranque en frio es el momento donde mas barato sale equivocarse de proyecto.

## Detalle

El contenido y el formato del BATON estan en `16_SOURCES/SKILLS/01.SKILLS/10.SKILL.BATON.txt`.
El procedimiento de apertura, ejecucion y cierre, en `16_SOURCES/SKILLS/01.SKILLS/22.SKILL.PROJECT_LIFECYCLE_POLICY.txt`.
El traspaso, la recuperacion despues de un corte y el cierre, en `references/traspaso-y-cierre.md`.
El BATON vivo de este repositorio es `03_CONTINUITY/BATON/00.0_BATON_SKILLMACHINE.txt`.

## Nota para Pablo

El BATON de este repositorio tiene 141 KB y bloques de HEAD antiguos. Esta anotado en el inventario como deuda: sirve, pero hay que podarlo para que siga siendo un arranque y no un archivo historico.

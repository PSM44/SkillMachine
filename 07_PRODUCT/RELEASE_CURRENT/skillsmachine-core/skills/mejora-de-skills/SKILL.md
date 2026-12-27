---
name: mejora-de-skills
description: "Revisa, consolida y archiva las skills y controles que se estan usando, con datos de uso en vez de opinion. Usala al cerrar una sesion para anotar candidatos, cada cierta cantidad de sesiones para la revision completa, y cada vez que se cambia de modelo. No la uses para escribir una skill nueva desde cero sin haber revisado si ya existe una que la cubra."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "02_IDEAS/SKILLS_PROPOSED/SKILL_GRC.CANDIDATES.ACTIVE.txt; 08_DOCUMENTATION/00_MAP_OF_CONTENT/SESSION.LEARNING.REVIEW.ACTIVE.txt; 18_TOOLS/A_Tools/DocumentConsistencyAudit/"
  alcance_fuentes: "solo en SkillsMachine"
  ultima_evaluacion: "PENDIENTE"
---
# Mejora de skills y controles

## Contrato

**Cuando aplica.** Al cerrar una sesion, para anotar candidatos. Cada cinco sesiones, para la revision completa. Al cambiar de modelo. Cuando aparece la idea de crear una skill nueva.

**Cuando no aplica.** Escribir una skill nueva sin revisar antes si ya hay una que cubre el tema.

**Como.**
1. Toda idea entra como candidato, con fecha y origen. Nunca directo al canon. Las etapas estan en `references/ciclo-de-propuesta.md`. [sin medir: B-012, C-302]
2. En la revision, mirar los datos: que skill se cargo, cual no se cargo nunca, y cual se cargo y aun asi fallo.
3. Preferir mejorar una skill existente antes que crear otra. Preferir marcar como superada antes que borrar, y anotar cual la reemplaza: un tema tiene una sola version activa. [sin medir: A-001]
4. Lo que no se uso en tres meses se archiva. Si hace falta, vuelve.
5. Para promover un cambio, pasar sus casos de prueba: uno que debe activar, uno que no, y uno ambiguo. Reservar casos que no se usaron para ajustar el texto. [sin medir: B-012]
6. Al cambiar de modelo, volver a medir antes de confiar en los resultados anteriores.

**Cuando termina.** Cuando cada candidato quedo clasificado y la decision tiene fecha. La revision cierra con decisiones, no con una lista mas larga.

**Permitido.** Anotar candidatos. Proponer consolidaciones y archivos. Medir.

**Prohibido.**
- Promover a canon sin autorizacion explicita y sin pasar las pruebas.
- Dejar que la IA genere skills por su cuenta y las de por buenas. No hay evidencia de que ayuden: la medicion disponible les da un rendimiento algo peor que no tener nada, mientras las curadas por una persona suben el exito de 33,9 a 50,5 por ciento.
- Agregar sin sacar. Cada revision debe poder archivar.
- Instalar una skill de afuera sin leer su SKILL.md y sus scripts, sin fijar su version y sin mirar quien la publica. Las estrellas y las descargas no dicen nada de su seguridad.
- Repetir un mismo valor en varios documentos. En su lugar, escribirlo una vez en su dueno y citarlo. [sin medir: B-022]
- Reescribir una entrada historica del registro. En su lugar, una entrada nueva que cierra la anterior.

**Por que.** La biblioteca engorda porque las revisiones solo agregan, y cada artefacto que sobra le baja el rendimiento a los que sirven: con distractores al lado, la IA carga las skills correctas en uno de cada tres intentos.

## Detalle

Las 45 propuestas incorporadas o descartadas, sin medir, estan en `PROPUESTAS.md`.
El registro de candidatos vive en `02_IDEAS/SKILLS_PROPOSED/SKILL_GRC.CANDIDATES.ACTIVE.txt` (solo en SkillsMachine), que es de solo agregar.
La revision de aprendizaje de cada sesion, en `08_DOCUMENTATION/00_MAP_OF_CONTENT/SESSION.LEARNING.REVIEW.ACTIVE.txt` (solo en SkillsMachine).
La cadencia de auditoria, en `18_TOOLS/A_Tools/DocumentConsistencyAudit/` (solo en SkillsMachine), que ya la tiene definida en las sesiones 5, 10 y 15.

## Nota para Pablo

Esta skill es el ritual que preguntaste. El dato que la hace posible es el registro de que skill se cargo en cada sesion, que hoy no existe. Quedo anotado en el inventario como lo siguiente que conviene construir.

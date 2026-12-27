---
name: arquitectura-de-proyecto
description: "Decide que carpetas y archivos deben existir en un proyecto, cuando materializar una nueva y como nombrar rutas e identificadores. Usala al crear o reparar la estructura de un repositorio, al decidir donde va un artefacto nuevo, y al promover o retirar una carpeta. No la uses para el contenido interno de los archivos ni para el inventario, que es inventario-del-proyecto."
license: Proprietary
metadata:
  aprobado: "2026.12.26.20.03"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "SkillsLake/01.SKILLS/SKILL.PROJECT_INFORMATION_ARCHITECTURE.txt; SkillsLake/01.SKILLS/06.SKILL.WBS.txt; SkillsLake/01.SKILLS/07.SKILL.FILE_CONTENT.txt; GRCLake/00.POLICIES/POLICY.REPOSITORY.ARCHITECTURE.txt"
  controles: "GRCLake/01.CONTROLS/CONTROL.REPOSITORY.ARCHITECTURE.VALIDATION.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Arquitectura de proyecto

## Contrato

**Cuando aplica.** Crear o reparar la estructura de un repositorio. Decidir donde vive un artefacto nuevo. Promover, agrupar o retirar una carpeta.

**Cuando no aplica.** El contenido interno de un archivo. El inventario del filesystem.

**Como.**
1. Conocer el arbol completo posible sin crearlo. El maximo logico se documenta, el minimo fisico se materializa.
2. Materializar una carpeta solo si hay tres artefactos reales y duraderos, o un limite duro que lo justifique: autoridad, seguridad, permisos, interfaz operativa, separacion entre fuente y generado, o ciclo de vida propio.
3. Separar siempre fuente de generado. Lo generado no se edita a mano.
4. Nombrar segun las reglas de identificadores, sin inventar prefijos numericos nuevos.
5. Para mover contenido existente, escribir primero el plan: archivos, referencias, manifiestos, scripts, impacto en git, vuelta atras y validacion.

**Cuando termina.** Cuando la estructura pasa el validador del repositorio y cada carpeta materializada tiene justificacion escrita.

**Permitido.** Proponer el plan de promocion. Crear lo justificado. Declarar una carpeta como retirada.

**Prohibido.**
- Carpetas vacias por simetria o cosmeticas. Un README de relleno no cuenta como artefacto.
- Mover contenido existente en silencio. En su lugar, plan y autorizacion.
- Colapsar una carpeta automaticamente porque bajo de tres archivos.
- Editar a mano lo que produce el build. En su lugar, cambiar la fuente y regenerar.

**Por que.** El arbol crece por simetria y despues nadie encuentra nada, y mover sin plan rompe manifiestos y validadores que no estan a la vista.

## Detalle

El catalogo de roles, los perfiles y el ciclo de materializacion estan en `SkillsLake/01.SKILLS/SKILL.PROJECT_INFORMATION_ARCHITECTURE.txt`, que es el dueno unico de este tema.
Los identificadores y el WBS interno, en `SkillsLake/01.SKILLS/06.SKILL.WBS.txt`.
Las reglas locales de este repositorio, en `GRCLake/00.POLICIES/POLICY.REPOSITORY.ARCHITECTURE.txt`.

## Nota para Pablo

Esta es la skill que ya decia que las carpetas vacias estan prohibidas y que las cinco lakes de este repositorio son una excepcion declarada. Por eso el starter kit quedo como estandar para los proyectos que consumen, y no como forma de este root.

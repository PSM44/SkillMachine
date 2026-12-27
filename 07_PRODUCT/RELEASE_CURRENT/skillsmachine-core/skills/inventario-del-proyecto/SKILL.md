---
name: inventario-del-proyecto
description: "Describe el contenido real de un proyecto en disco de forma determinista y legible para humanos y para IA. Usala cuando haya que saber que hay en un repositorio, detectar deriva entre lo declarado y lo real, o preparar contexto antes de un cambio estructural. No la uses para interpretar negocio, sacar conclusiones ni decidir que se cambia."
license: Proprietary
metadata:
  aprobado: "2026.12.26.20.03"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/09.SKILL.RADAR.txt; 18_TOOLS/A_Tools/Radar/"
  alcance_fuentes: "solo en SkillsMachine"
  ultima_evaluacion: "PENDIENTE"
---
# Inventario del proyecto

## Contrato

**Cuando aplica.** Antes de un cambio estructural. Al retomar un repositorio que no se conoce. Al sospechar deriva entre registros y disco.

**Cuando no aplica.** Interpretar el negocio, sacar conclusiones o decidir. El inventario describe, no decide.

**Como.**
1. Correr el inventario y dejar sus salidas en la carpeta que le corresponde, con una marca de tiempo compartida por la corrida.
2. Producir el indice y las vistas acordadas, siempre las mismas, para que dos corridas sean comparables.
3. No seguir enlaces simbolicos ni accesos directos de la capa de navegacion. Listarlos con su destino y su estado.
4. Contar una sola vez lo que es el mismo archivo con dos nombres.
5. Comparar contra la corrida anterior y reportar lo que cambio, sin proponer arreglos.

**Cuando termina.** Cuando existen las salidas de la corrida y el resumen de diferencias. La frescura se mide contra la corrida anterior, no contra el ultimo commit.

**Permitido.** Leer todo el arbol. Calcular hashes. Describir enlaces rotos.

**Prohibido.**
- Incluir contenido marcado como no publicable en las vistas que se suben a una IA.
- Reparar enlaces o rutas en silencio. En su lugar, listarlos como rotos.
- Cargar el inventario completo por defecto en una sesion. En su lugar, el indice.
- Tratar el inventario como autoridad. Describe lo que hay, no lo que debe haber.

**Por que.** Sin una descripcion determinista del disco, cualquier auditoria es opinion, y las salidas completas son tan grandes que si se cargan por defecto desplazan al trabajo.

## Detalle

El contrato completo de salidas, segmentacion y campos esta en `16_SOURCES/SKILLS/01.SKILLS/09.SKILL.RADAR.txt` (solo en SkillsMachine).
El programa que lo genera y sus corridas, en `18_TOOLS/A_Tools/Radar/` (solo en SkillsMachine). En otro proyecto hay que llevar uno, o armar el inventario a mano y decirlo.

## Nota para Pablo

Las corridas historicas de este inventario son 879 MB en la carpeta old, casi todo el peso del repositorio. Esta anotado en el inventario de artefactos como lo primero que conviene archivar fuera del root.

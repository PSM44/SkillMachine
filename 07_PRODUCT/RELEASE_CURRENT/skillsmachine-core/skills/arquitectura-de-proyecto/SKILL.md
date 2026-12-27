---
name: arquitectura-de-proyecto
description: "Decide que carpetas y archivos deben existir en un proyecto, cuando materializar una nueva y como nombrar rutas e identificadores. Usala al crear o reparar la estructura de un repositorio, al decidir donde va un artefacto nuevo, y al promover o retirar una carpeta. No la uses para el contenido interno de los archivos ni para el inventario, que es inventario-del-proyecto."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/SKILL.PROJECT_INFORMATION_ARCHITECTURE.txt; 16_SOURCES/SKILLS/01.SKILLS/06.SKILL.WBS.txt; 16_SOURCES/SKILLS/01.SKILLS/07.SKILL.FILE_CONTENT.txt; 16_SOURCES/GRC/00.POLICIES/POLICY.REPOSITORY.ARCHITECTURE.txt"
  controles: "16_SOURCES/GRC/01.CONTROLS/CONTROL.REPOSITORY.ARCHITECTURE.VALIDATION.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Arquitectura de proyecto

## Contrato

**Cuando aplica.** Crear o reparar la estructura de un repositorio. Decidir donde vive un artefacto nuevo. Promover, agrupar o retirar una carpeta.

**Cuando no aplica.** El contenido interno de un archivo. El inventario del filesystem.

**Como.**
0. Antes de decidir donde va algo, abrir `references/CATALOGO.md`. Trae las 25 carpetas con sus subcarpetas, los diez archivos minimos, que va y que NO va en cada uno, y la tabla de desambiguacion de los nombres que se confunden.
1. Conocer el arbol completo posible sin crearlo. El maximo logico se documenta, el minimo fisico se materializa.
2. Materializar una carpeta solo si hay tres artefactos reales y duraderos, o un limite duro que lo justifique: autoridad, seguridad, permisos, interfaz operativa, separacion entre fuente y generado, o ciclo de vida propio.
3. Separar siempre fuente de generado. Lo generado no se edita a mano.
4. Nombrar segun las reglas de identificadores, sin inventar prefijos numericos nuevos. Cada familia de codigos tiene un archivo dueno que la define, y los demas solo la citan. [sin medir: A-003]
5. Para mover contenido existente, escribir primero el plan: archivos, referencias, manifiestos, scripts, impacto en git, vuelta atras y validacion.
6. Si el proyecto hace un producto, separar en el roadmap los modulos del producto del trabajo comprometido. Ver `references/producto-y-roadmap.md`. [sin medir: B-025, B-026]

**Cuando termina.** Cuando la estructura pasa el validador del repositorio y cada carpeta materializada tiene justificacion escrita.

**Permitido.** Proponer el plan de promocion. Crear lo justificado. Declarar una carpeta como retirada.

**Prohibido.**
- Carpetas vacias por simetria o cosmeticas. Un README de relleno no cuenta como artefacto. La excepcion es el root de SkillsMachine, que materializa el arbol completo a pedido de su dueño: ver `decisiones/ADR-0007-arbol-completo-visible.md`.
- Mover contenido existente en silencio. En su lugar, plan y autorizacion.
- Colapsar una carpeta automaticamente porque bajo de tres archivos.
- Editar a mano lo que produce el build. En su lugar, cambiar la fuente y regenerar.
- Escribir una version, un respaldo o una auditoria como si fuera un modulo del producto. En su lugar, va en la tabla de trabajo. [sin medir: B-025]

**Por que.** El arbol crece por simetria y despues nadie encuentra nada, y mover sin plan rompe manifiestos y validadores que no estan a la vista.

**Cuando aplica el catalogo.** El catalogo responde tres preguntas distintas: que carpetas puede tener el proyecto, que archivos no pueden faltar, y donde va una cosa concreta que tenes en la mano. Para lo tercero, la tabla de desambiguacion es lo primero que hay que mirar: resuelve, entre otras, la confusion entre el rumbo del producto, el plan de la tarea de hoy y una idea sin comprometer.

## Detalle

El catalogo completo de carpetas, subcarpetas y archivos minimos esta en `references/CATALOGO.md`, con lo que va y lo que no va en cada uno.
Donde vive el roadmap y por que, en `decisiones/ADR-0006-donde-vive-el-roadmap.md`.
El catalogo de roles, los perfiles y el ciclo de materializacion estan en `16_SOURCES/SKILLS/01.SKILLS/SKILL.PROJECT_INFORMATION_ARCHITECTURE.txt`, que es el dueno unico de este tema.
Los identificadores y el WBS interno, en `16_SOURCES/SKILLS/01.SKILLS/06.SKILL.WBS.txt`.
Las reglas locales de este repositorio, en `16_SOURCES/GRC/00.POLICIES/POLICY.REPOSITORY.ARCHITECTURE.txt`.

## Nota para Pablo

Esta es la skill que ya decia que las carpetas vacias estan prohibidas y que las cinco lakes de este repositorio son una excepcion declarada. Por eso el starter kit quedo como estandar para los proyectos que consumen, y no como forma de este root.

El catalogo es la respuesta a tu pedido de un documento que explique todas las carpetas, subcarpetas y archivos minimos, con una explicacion de cada uno. La parte que mas te sirve es la tabla de desambiguacion: la regla corta es que el ROADMAP lleva solo lo comprometido, el plan de la tarea de hoy va en el BATON porque muere con la sesion, y lo que se esta conversando va en 02_IDEAS hasta que se decida.

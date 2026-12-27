---
name: inicio-de-proyecto
description: "Da de alta un proyecto nuevo: define su primer resultado, sus limites de inversion y el conjunto minimo de skills y controles que va a usar. Usala cuando se crea un proyecto, cuando se inscribe uno existente en SkillsMachine, o cuando un proyecto no tiene HUMAN, BATON ni inventario. No la uses para retomar una sesion ya abierta ni para reparar la estructura de un repositorio existente."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/GRC/AA.CONSTITUTION/; 16_SOURCES/SKILLS/01.SKILLS/20.SKILL.PROJECT_BOOTSTRAP_POLICY.txt; 07_PRODUCT/USECASES/01.NEW_PROJECT/"
  controles: "16_SOURCES/GRC/01.CONTROLS/CONTROL.BETA_FUNCTIONALITY_GATE.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Inicio de proyecto

## Contrato

**Cuando aplica.** Nace un proyecto, o uno existente se inscribe en SkillsMachine, o le faltan los tres artefactos minimos.

**Cuando no aplica.** Retomar una sesion, que es continuidad-de-sesion. Reparar un repositorio que ya tiene estructura, que es arquitectura-de-proyecto.

**Como.**
1. Clasificar la salida esperada: producto ejecutable o entregable documental. Si no esta clara, preguntar y no seguir.
2. Definir el primer resultado concreto, el mockup minimo y lo minimo necesario para cumplirlo.
3. Fijar los limites de inversion: tiempo, costo, esfuerzo y el gatillo del plan B, antes de ejecutar.
4. Crear los tres artefactos minimos y nada mas: el documento HUMAN, el BATON de arranque en frio y el indice del inventario.
5. Elegir el conjunto de skills del proyecto y declararlo. De una a tres por tarea; cuatro o mas degrada el resultado.
6. Declarar que controles aplican y cuales no.

**Cuando termina.** Cuando existen los tres artefactos, el primer resultado esta escrito con sus limites, y el conjunto de skills esta declarado. No se expande el proyecto antes de eso.

**Permitido.** Crear la estructura minima. Proponer el conjunto de skills. Registrar ideas en el backlog.

**Prohibido.**
- Crear carpetas vacias por simetria. En su lugar, materializar cuando haya tres artefactos reales o un limite duro que lo justifique.
- Abrir un segundo frente activo sin cerrar, pausar o bajar de prioridad el anterior.
- Empezar a construir sin limite de inversion ni plan B declarados.
- Contar como avance un informe, un plan o un script si el resultado prometido no cambio. En su lugar, mostrar el resultado funcionando. [sin medir: B-004, C-301]
- Copiar el nucleo transversal dentro del proyecto. En su lugar, instalar el paquete y fijar su version.

**Por que.** Sin primer resultado definido, los proyectos se expanden en gobernanza y herramientas y nunca llegan a producto. Ver decisiones/ADR-0002-nucleo-como-paquete.md.

## Detalle

La secuencia completa y los criterios de cierre estan en `16_SOURCES/GRC/AA.CONSTITUTION/`.
El contrato de nacimiento fisico y los artefactos minimos, en `16_SOURCES/SKILLS/01.SKILLS/20.SKILL.PROJECT_BOOTSTRAP_POLICY.txt`.
La plantilla de carpetas para el proyecto que recibe esta en el starter kit, que es material del proyecto consumidor y no de este repositorio.

## Nota para Pablo

Esta skill es la respuesta a tu pregunta de si se justifica una skill de inicio de proyecto. Si, pero su trabajo no es crear carpetas, es elegir el conjunto de skills y fijar los limites. La estructura la pone el starter kit.

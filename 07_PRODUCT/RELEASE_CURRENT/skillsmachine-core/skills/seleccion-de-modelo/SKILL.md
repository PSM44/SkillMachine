---
name: seleccion-de-modelo
description: "Elige modelo, herramienta y modo de trabajo para una tarea, y controla el gasto. Usala al empezar una tarea que cuesta tokens o dinero, al evaluar una herramienta o un modelo local nuevo, y cuando convenga bajar de modelo. No la uses para ejecutar la tarea ni para decidir el alcance."
license: Proprietary
metadata:
  aprobado: "2026.12.26.20.03"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/27.SKILL.MODEL_ROUTING_POLICY.txt; 16_SOURCES/SKILLS/01.SKILLS/04.SKILL.COST_CONTROL.txt; 16_SOURCES/SKILLS/01.SKILLS/SKILL.LOCAL_MODEL_CAPABILITY_TESTING.txt; 16_SOURCES/SKILLS/01.SKILLS/SKILL.AI_AGENT_TOOL_GOVERNANCE.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Seleccion de modelo y de herramienta

## Contrato

**Cuando aplica.** Antes de una tarea con costo relevante. Al probar un modelo local o una herramienta nueva. Cuando una tarea simple esta corriendo en el modelo mas caro.

**Cuando no aplica.** Ejecutar la tarea. Definir el alcance.

**Como.**
1. Separar la tarea en planificar, ejecutar y verificar. No es el mismo modelo para las tres.
2. Estimar el costo antes de empezar y comparar contra el presupuesto del periodo.
3. Elegir el modelo mas barato que cumpla, y subir solo cuando el barato falle de forma demostrada.
4. Una herramienta nueva no se adopta porque instala bien. Se prueba contra el flujo real: leer, planificar, aprobar, construir, mostrar diferencias, probar y confirmar.
5. Un modelo local no esta listo porque responde. Se prueba llamada a herramientas, seguimiento de instrucciones, formato y resistencia a inventar.

**Cuando termina.** Cuando hay modelo elegido con su razon, costo estimado y limite de corte, o cuando la herramienta quedo rechazada con su motivo.

**Permitido.** Proponer el cambio de modelo. Medir y registrar costo. Rechazar una herramienta.

**Prohibido.**
- Superar el presupuesto del periodo. En su lugar, cortar y avisar.
- Adoptar una herramienta sin probarla contra el flujo real.
- Atribuir una ejecucion a un modelo o herramienta que no se puede verificar.
- Volver a medir una skill con otro modelo y suponer que rinde igual.

**Por que.** La efectividad cambia por modelo y por herramienta, y sin estimacion previa el gasto se descubre cuando ya ocurrio.

## Detalle

La matriz practica de modelos y modos esta en `16_SOURCES/SKILLS/01.SKILLS/27.SKILL.MODEL_ROUTING_POLICY.txt`.
Los presupuestos, la estimacion previa y el corte duro, en `16_SOURCES/SKILLS/01.SKILLS/04.SKILL.COST_CONTROL.txt`, que es el dueno del corte.
Las pruebas de un modelo local, en `16_SOURCES/SKILLS/01.SKILLS/SKILL.LOCAL_MODEL_CAPABILITY_TESTING.txt`.

## Nota para Pablo

Habia tres doctrinas de ruteo en conflicto: una prefiere local, otra prefiere nube y una tercera es conceptual. Aca manda la practica y el corte de costo tiene un solo dueno. El conflicto quedo anotado en el inventario para que lo resuelvas de una vez.

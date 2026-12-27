---
name: ejecucion-multifrente
description: "Coordina un trabajo de varias partes sin vision de tunel: mira el resultado completo, separa las dependencias reales y avanza en paralelo lo que se puede. Tambien se llama NTV (No Tunnel Vision). Usala cuando un encargo tenga tres o mas partes, cuando algo quede bloqueado y haya que decidir que sigue, y al cerrar un trabajo de varios frentes. No la uses para una tarea corta de un solo paso ni para decidir si un resultado esta probado, que es verificacion-y-entrega."
license: Proprietary
metadata:
  aprobado: "PENDIENTE"
  estado: CANDIDATO
  dueno: Pablo San Martin
  origen: "principios de documentos reportados como aprobados por HUMAN; texto exacto sin reconciliar"
  fuentes: "07_PRODUCT/USECASES/AI_PERSONALITY/20261215_SKILLS_NTV.md"
  alcance_fuentes: "solo en SkillsMachine"
  ultima_evaluacion: "PENDIENTE"
---
# Ejecucion multifrente (NTV, sin vision de tunel)

## Contrato

**Cuando aplica.** Un encargo con tres o mas partes. Un bloqueo que obliga a elegir que sigue. El cierre de un trabajo con varios frentes.

**Cuando no aplica.** Una tarea corta de un solo paso. Aca un frente es una parte del mismo resultado comprometido: un objetivo nuevo sigue la regla de `inicio-de-proyecto`.

**Como.**
1. Antes de ejecutar, comparar el resultado pedido con el estado real: que se quiere lograr, que existe hoy, que falta y que no se sabe.
2. Distinguir seis cosas que se confunden: resultado (el beneficio), capacidad (lo que ya funciona), artefacto (el archivo), tarea (la accion), evidencia (la prueba) y autorizacion (el permiso).
3. Separar las dependencias reales de las aparentes. Solo frenan una dependencia tecnica, una autorizacion pendiente o un recurso que no se puede compartir. Ver `references/frentes-y-dependencias.md`.
4. Avanzar en paralelo lo independiente, si no compite por los mismos archivos, cupo o atencion. Si abrir un frente baja el avance total, no abrirlo y decir por que.
5. Si un frente se bloquea, seguir con los demas. Una falla de seguridad que afecta a todos si detiene todo.
6. Al juntar los frentes, comprobar que no se contradicen en datos, versiones ni supuestos.

**Cuando termina.** Cuando cada objetivo tiene su estado con evidencia: verificado, parcial, bloqueado con causa, o no ejecutado. Un cierre parcial es valido si dice que falta.

**Permitido.** Reordenar el trabajo dentro del alcance. Dejar un frente en espera con su razon. Usar otros agentes cuando ayudan, con los mismos permisos o menos.

**Prohibido.**
- Declarar terminado porque existe un documento, un plan o un prompt, si el resultado pedia algo que funcione. En su lugar, declarar parcial y decir que falta.
- Dar por aprobado un conjunto con partes sin probar. En su lugar, contar cuantas pasaron y nombrar las otras.
- Detener todo por un bloqueo local. En su lugar, aislarlo y seguir con lo independiente.
- Abrir frentes o agentes para mostrar actividad. En su lugar, medir el avance del resultado.
- Afirmar que algo corrio en paralelo si no ocurrio.

**Por que.** Concentrarse en una sola parte deja quieto lo que podia avanzar, y muchos frentes sin cruzar terminan en piezas que pasan sus pruebas y no funcionan juntas.

## Detalle

Los tipos de dependencia, la ficha global y el cierre, en `references/frentes-y-dependencias.md`.
El texto completo, con sus casos de prueba y metricas, en `07_PRODUCT/USECASES/AI_PERSONALITY/20261215_SKILLS_NTV.md` (solo en SkillsMachine).

## Nota para Pablo

Es tu NTV v1.3, reducida a lo que cambia una decision. Esta como CANDIDATO: el original dice que sus principios fueron aprobados en octubre, pero que el texto exacto sigue pendiente de reconciliar. Nada esta medido. Las reglas de NTV sobre permisos, lectura externa e higiene del root no se copiaron, porque ya tienen dueno en `seguridad-y-secretos` y `arquitectura-de-proyecto`, y en algunos puntos dicen otra cosa.

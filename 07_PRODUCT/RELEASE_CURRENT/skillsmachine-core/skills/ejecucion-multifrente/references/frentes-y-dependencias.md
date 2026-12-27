# Frentes y dependencias

- aprobado: PENDIENTE
- skill: ejecucion-multifrente
- fuente: `07_PRODUCT/USECASES/AI_PERSONALITY/20261215_SKILLS_NTV.md` (solo en SkillsMachine), resumida
  el 2026-12-27
- medicion: SIN MEDIR.

Usar solo lo que el trabajo necesita. Una tarea rutinaria no lleva ficha ni grafo.

## 1. Ficha global

```yaml
resultado: que beneficio se busca y para quien
objetivos: [id estable de cada uno]
estado_actual: {fuente: ..., nivel: VERIFICADO | INFORMADO | DESCONOCIDO}
medida: [que se mide, valor de hoy, meta o DESCONOCIDO]
limites: [seguridad, costo, tiempo, calidad]
permisos: [que esta autorizado y hasta donde]
frentes_activos: [...]
frentes_bloqueados: [frente, causa exacta]
siguiente: que se puede empezar ahora sin riesgo
```

## 2. Metodo

Objetivos, ciclos, grafo de tareas, recursos, cruce y cierre. En el original: GOALS, LOOPS, GRAPH/DAG,
CROSS_CHECK y TERMINAL_CONVERGENCE.

- Cada ciclo tiene punto de guardado, condicion de salida y limite de costo.
- El grafo no tiene vueltas dentro de una misma iteracion. Repetir es una iteracion nueva.
- Si cambia la informacion, rehacer el orden. No defender el plan viejo.

## 3. Tipos de dependencia

| Tipo | Frena | Ejemplo |
| --- | --- | --- |
| Tecnica (HARD) | Si | No se prueba el instalador antes de construirlo |
| Autorizacion (GATE) | Si, solo el efecto | Se prepara el cambio, no se publica |
| Recurso exclusivo (RESOURCE_EXCLUSION) | Si, mientras dura | Dos tareas editan el mismo archivo |
| Preferencia (SOFT) | No | Seria comodo tener antes el logo |
| Informativa (INFORMATIONAL) | No | Conviene avisar a otro equipo |

Cada tarea del grafo declara, como minimo: id, objetivo, responsable, de que depende y por que tipo, que
entrega, como se acepta, que archivos toca, vuelta atras y estado.

## 4. Decidir que va en paralelo

1. Tiene permiso, recursos y entradas listas.
2. No escribe lo mismo que otro frente. Un archivo tiene un solo escritor a la vez.
3. Alguien puede revisar e integrar su resultado. Si no, se acumula trabajo sin cerrar.
4. Ningun frente queda postergado para siempre: revisarlo al cerrar cada ciclo.

Si un efecto quedo incierto, por ejemplo un envio que no confirmo, comprobar que paso antes de repetir.

## 5. Cierre

1. Cada objetivo contra lo que de verdad funciona.
2. Contratos entre frentes: unidades, fechas, versiones y supuestos.
3. Resultados tal cual: 36 de 37 no es 37 de 37, y un caso escrito no es un caso corrido.
4. Riesgos abiertos, decisiones que faltan y siguiente paso.
5. Revision por alguien distinto si el riesgo es alto. Otro agente no es un auditor externo.

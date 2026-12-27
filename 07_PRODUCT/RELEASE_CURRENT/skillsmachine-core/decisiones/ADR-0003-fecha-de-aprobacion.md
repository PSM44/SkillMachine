# ADR-0003 El control de documentos es por fecha y hora de aprobacion

- aprobado: 2026.12.26.20.03
- estado: VIGENTE

## Contexto
Los artefactos de este repositorio traian versiones (v1.3, v4.0, v5.0) puestas a mano,
sin regla de incremento. Dos archivos del mismo tema tenian versiones distintas sin que
se pudiera saber cual era posterior.

## Decision
Cada skill, control y decision lleva en su encabezado `aprobado` con formato
`yyyy.mm.dd.HH.mm`, hora de America/Santiago. Ese campo es la autoridad para saber que
es posterior. El paquete conserva un numero de version porque el formato de plugin lo exige,
pero no se usa para comparar documentos.

## Alternativas descartadas
- Versionado semantico por artefacto: exige una regla de incremento que nadie aplica a mano.
- Fecha del archivo en disco: cambia al copiar, mover o restaurar.

## Consecuencia
`INDICE.md` se genera leyendo ese campo y ordena por fecha de aprobacion.
Preferencia declarada por Pablo: las fechas por sobre el versionado.

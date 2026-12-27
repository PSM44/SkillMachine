# ADR-0004 Las reglas mecanicas se aplican con hooks, no con prosa

- aprobado: 2026.12.26.20.03
- estado: VIGENTE

## Contexto
Los controles GRC repetian sus prohibiciones en varios archivos para que la IA las viera
aunque no cargara el control. Eso creo duplicacion: la misma regla escrita en cuatro lugares,
con redacciones que empezaron a diferir.

## Decision
Una regla que se puede comprobar mecanicamente vive una sola vez, en
`scripts/reglas.json`, y la aplica un hook antes de ejecutar: `Invoke-GuardiaComandos.ps1`
para Bash y `Invoke-GuardiaEscritura.ps1` para escrituras. Las skills citan la regla por su
identificador y no copian su texto. Las reglas que exigen criterio humano quedan en prosa
dentro de la skill.

## Alternativas descartadas
- Seguir copiando la regla en cada skill: es la duplicacion que se quiere eliminar.
- Confiar en que la IA leyo el control: con distractores al lado, las skills correctas se
  cargan en uno de cada tres intentos.

## Consecuencia
Las ocho prohibiciones mecanicas rigen aunque ninguna skill se cargue. Cada regla tiene
prueba automatica en `scripts/test/test_reglas.py`, con casos que deben bloquearse y casos
que deben pasar, para que una regla nueva no bloquee trabajo legitimo.

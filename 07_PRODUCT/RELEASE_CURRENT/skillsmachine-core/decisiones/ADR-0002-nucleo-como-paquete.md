# ADR-0002 El nucleo transversal se distribuye como paquete, no se copia

- aprobado: 2026.12.26.20.03
- estado: VIGENTE
- skills: inicio-de-proyecto, arquitectura-de-proyecto

## Contexto
Hasta ahora, cada proyecto recibia las skills como archivos compilados por BUILD y
pegados dentro del proyecto. Cada copia envejece por su cuenta y nadie sabe cual version
tiene cada proyecto.

## Decision
El nucleo se publica como un paquete versionado con su propio manifiesto, en
`07_PRODUCT/RELEASE_CURRENT/skillsmachine-core`, y los proyectos lo instalan y fijan su version.
La estructura de carpetas que recibe el proyecto es el starter kit, que es material del
proyecto consumidor. Las cinco lakes siguen siendo la forma de este repositorio,
que es la biblioteca, no el producto instalado.

## Alternativas descartadas
- Seguir copiando los compilados: no hay forma de saber que version corre en cada proyecto.
- Adoptar el starter kit como forma de este root: obliga a mover mas de 300 referencias
  en scripts y manifiestos por una ganancia cosmetica.

## Consecuencia
La maquinaria actual de BUILD y casos de uso sigue funcionando sin cambios mientras el
paquete se prueba. Si el paquete resulta, BUILD pasa a generar el paquete en vez de copias.

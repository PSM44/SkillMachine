# ADR-0001 Stage explicito, archivo por archivo

- aprobado: 2026.12.26.20.03
- estado: VIGENTE
- skill: git-staging-explicito

## Contexto
Este repositorio mezcla fuente, salida generada por BUILD, corridas de inventario,
configuracion local y carpetas de intercambio temporal. Un stage amplio toma todo
eso de una vez. Ya ocurrieron commits con contenido no buscado y deriva entre los
registros y el disco.

## Decision
Toda preparacion de cambios nombra las rutas una por una. Quedan prohibidos
`git add -A`, `git add .`, los patrones amplios, `--no-verify` y `git push --force`.
`--force-with-lease` sigue permitido en la rama propia.

## Alternativas descartadas
- Confiar en .gitignore: no cubre archivos rastreados que cambian por accidente.
- Revisar el diff despues del add: el error ya esta en el indice y se pasa por alto.

## Consecuencia
Preparar cambios cuesta mas tiempo. A cambio, cada commit dice solo lo que se quiso decir.
La regla se aplica con un hook de comandos, no con prosa, asi que rige con o sin skill cargada.

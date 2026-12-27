---
name: git-staging-explicito
description: "Prepara, confirma y publica cambios en git con stage explicito, archivo por archivo. Usala antes de cualquier git add, commit, push o merge, y cuando el worktree tenga cambios sin clasificar. No la uses para resolver conflictos de merge, reescribir historia, ni para operaciones de solo lectura como status, log o diff."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/SKILL.GIT_STRUCTURAL_CHANGE_GOVERNANCE.txt; 16_SOURCES/SKILLS/01.SKILLS/16.SKILL.CHECKPOINT_ROLLBACK.txt; AGENTS.md"
  controles: "16_SOURCES/GRC/01.CONTROLS/GRC.UNKNOWN_WORKTREE_STATE_HARD_STOP.txt"
  alcance_fuentes: "solo en SkillsMachine"
  ultima_evaluacion: "PENDIENTE"
---
# Stage explicito en git

## Contrato

**Cuando aplica.** Cualquier operacion que cambie el estado del repositorio: add, commit, push, merge, reset, checkout con perdida.

**Cuando no aplica.** Lectura pura. Conflictos de merge y reescritura de historia tienen procedimiento propio.

**Como.**
1. Inventariar con `git status --short --untracked-files=all`.
2. Clasificar cada ruta: cambio buscado, cambio accidental, artefacto temporal, artefacto generado, reparacion de registro, desconocido.
3. Detenerse si queda algo desconocido.
4. Si el cambio toca varios archivos que deben quedar coherentes, o no se puede deshacer, respaldar antes y probar que el respaldo se restaura. Ver `references/respaldo-y-promocion.md`. [sin medir: B-014, B-024]
5. Preparar solo las rutas del cambio buscado, nombrandolas una por una.
6. Mostrar `git diff --cached --stat` y esperar autorizacion humana.
7. Confirmar y publicar solo con esa autorizacion.

**Cuando termina.** Cuando el commit existe y el worktree queda limpio, o cuando algo quedo sin clasificar. No hay tercer estado y no se reintenta mas de tres veces.

**Permitido.** Preparar rutas nombradas. Proponer la clasificacion. Correr la validacion previa. `--force-with-lease` en la propia rama.

**Prohibido.**
- `git add -A`, `git add .` y los patrones amplios. En su lugar, nombrar cada ruta.
- `--no-verify`. En su lugar, arreglar lo que el validador reclama.
- `git push --force` y `-f`. En su lugar, `--force-with-lease` y solo en la propia rama.
- Confirmar o publicar sin autorizacion explicita. En su lugar, mostrar el diff preparado y esperar.
- Restaurar todo, o usar `git reset --hard`, si hay trabajo que esta corrida no hizo. En su lugar, devolver solo los archivos del plan. [sin medir: B-008, B-014]
- `git clean` forzado. En su lugar, `git clean -n` y pasar la lista a cuarentena. [sin medir: B-018]

**Por que.** El stage amplio mezcla trabajo buscado con configuracion local, salidas generadas y temporales, y ya produjo commits sucios y deriva de registros. Ver decisiones/ADR-0001-stage-explicito.md.

## Detalle

La reconciliacion de movimientos por hash y la clasificacion fina estan en `16_SOURCES/SKILLS/01.SKILLS/SKILL.GIT_STRUCTURAL_CHANGE_GOVERNANCE.txt` (solo en SkillsMachine).
El respaldo y la vuelta atras, en `references/respaldo-y-promocion.md`.

## Nota para Pablo

El stage amplio, saltarse el validador, el push forzado y el `git clean` forzado no dependen de que la IA haya leido este archivo: el guardia de comandos los rechaza antes de ejecutar. Las demas prohibiciones si dependen de la lectura.

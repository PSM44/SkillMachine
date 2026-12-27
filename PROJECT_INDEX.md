# PROJECT INDEX — PS.SkillsMachine

- aprobado: 2026.12.27.02.40
- estructura: estandar de carpetas numeradas del starter kit, adaptado a este repositorio
- antes de mover algo: `07_PRODUCT/RELEASE_CURRENT/skillsmachine-core/skills/arquitectura-de-proyecto/references/CATALOGO.md`

## Donde esta cada cosa

| Carpeta | Que contiene | Antes estaba en |
| --- | --- | --- |
| `00_HUMAN/` | Autoridad humana, el roadmap comprometido y las decisiones | `HUMAN/`, `SyS/PROJECT.ROADMAP.ACTIVE.md` |
| `02_IDEAS/PRODUCT/` | Backlog y deuda tecnica, que son propuestas | `SyS/PROJECT.BACKLOG.ACTIVE.txt`, `SyS/TECHNICAL.DEBT.ACTIVE.txt` |
| `02_IDEAS/SKILLS_PROPOSED/` | Candidatos de Skills y de GRC, que no son canon | `SkillsLake/05.BACKLOG`, `SkillsLake/99.CANDIDATES`, `GRCLake/99.CANDIDATES` |
| `02_IDEAS/RESEARCH/LABS/` | Laboratorios y experimentos | `99.LABS/` |
| `03_CONTINUITY/BATON/` | El arranque en frio | `SyS/00.0_BATON_SKILLMACHINE.txt` |
| `06_AI_HARNESS/PROVIDERS/` | Adaptadores por proveedor de IA | `95.AI_MODULES/` |
| `07_PRODUCT/USECASES/` | Casos de uso compilados por BUILD, salida generada | `90.USECASE/` |
| `07_PRODUCT/RELEASE_CURRENT/` | El paquete que se entrega e instala | `PLUGIN/` |
| `08_DOCUMENTATION/00_MAP_OF_CONTENT/` | Registros y mapa de contenido | `00.CATALOG/` |
| `16_SOURCES/SKILLS/` | Las Skills, que son la fuente del producto | `SkillsLake/` |
| `16_SOURCES/GRC/` | Constitucion, politicas y controles | `GRCLake/` |
| `18_TOOLS/A_Tools/` | Herramientas: validacion, inventario, operaciones, cierre | `SyS/A_Tools/` |
| `90_ARCHIVE/` | Registro historico cerrado, que no se reescribe | `SyS/GRAPH_*`, `SyS/ImproveOp`, `SyS/CIS`, `SyS/Git`, `SyS/SkillSystem`, `OPTION_D`, `CLOSED.SUPERSEDED` |

El arbol esta materializado completo: las 25 carpetas de primer nivel y sus subcarpetas, cada
una con un README que dice que va y que NO va. Las que todavia no tienen contenido estan ahi a
proposito, como referencia viva de donde ira cada cosa. Ver
`07_PRODUCT/RELEASE_CURRENT/skillsmachine-core/decisiones/ADR-0007-arbol-completo-visible.md`.

## Reglas de arbitraje

1. Un tema tiene una sola autoridad canonica. Si el mismo contenido esta en dos lugares, uno
   de los dos esta mal.
2. La autoridad manda en este orden: humano, GRC, Skills, casos de uso, herramientas.
3. `07_PRODUCT/USECASES` es salida generada por `BUILD.ps1`. No se edita a mano.
4. `16_SOURCES` es la fuente. Lo que se entrega sale de ahi, no al reves.
5. `90_ARCHIVE` no se corrige: una entrada historica se cierra con una entrada nueva, y por eso
   sus rutas siguen nombrando la estructura anterior.
6. `old/` e `IA.History/` siguen fuera del control de versiones, en la maquina de Pablo.

## Que NO cambio en esta migracion

El contenido. Ningun archivo se edito salvo para corregir las rutas que nombraban la estructura
anterior, y ninguno se borro. Todo movimiento se hizo con `git mv`, asi que el historial de cada
archivo se conserva.

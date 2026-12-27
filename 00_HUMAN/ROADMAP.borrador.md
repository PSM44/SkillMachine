**BORRADOR, PENDIENTE DE APROBACION DE PABLO**

# Roadmap de SkillsMachine

- preparado: 2026.12.27
- aprobado: PENDIENTE
- mientras no se apruebe, el vigente es `00_HUMAN/ROADMAP.md`, que no se toco
- regla: aqui va solo lo comprometido, por mes o trimestre. El plan de la tarea va en el BATON y lo
  que se conversa sin decidir va en `02_IDEAS`. Ver
  `07_PRODUCT/RELEASE_CURRENT/skillsmachine-core/decisiones/ADR-0006-donde-vive-el-roadmap.md`

## 1. Lo que el producto ya hace

| Desde | Que hace | Que tan probado esta | Fuente |
| --- | --- | --- | --- |
| Agosto 2026 | Flujo interno minimo y gobernado (`FIRST_DEPLOY_V1`) | Declarado cerrado el 2026-08-29 | BATON, `MB-SM-077C` |
| Agosto 2026 | Registra proyectos y prepara el intercambio de mejoras (ProjectOps) | Dos inscritos: un laboratorio y CloseReport. Su suite tiene 1 falla y 164 comprobaciones que pasan | `18_TOOLS/A_Tools/ProjectOps/v0.1/State/PROJECT.REGISTRY.json`; deuda `TD-025` |
| 2026 | Valida el repositorio antes de cada commit | Corre en cada commit | `18_TOOLS/A_Tools/Validation/Validate-System.ps1` |
| 2026 | Describe lo que hay en el disco (RADAR) | Cubierto por la validacion | `18_TOOLS/A_Tools/Radar/RADAR.ps1` |
| Diciembre 2026 | Paquete instalable con 12 skills y 2 guardias que bloquean comandos y escrituras | Las guardias tienen pruebas. No se ha medido si las skills mejoran el resultado | `07_PRODUCT/RELEASE_CURRENT/skillsmachine-core/README.md` |
| Diciembre 2026 | Estructura estandar de 25 carpetas, con catalogo | Aplicada en este root, en una rama que aun no esta en `main` | `ADR-0007`; `PROJECT_INDEX.md` |

**A medio camino.** El actualizador de proyectos existe, pero su suite falla hoy porque espera un
archivo que no esta (deuda `TD-024`), y nunca se aplico a un proyecto real (`BL-PROD-001`).

## 2. Lo que falta

El repositorio no compromete **ninguna fecha** para lo que sigue. Por eso la columna del trimestre
esta en blanco: la completa Pablo. El orden sale de las dependencias escritas en
`02_IDEAS/PRODUCT/PROJECT.BACKLOG.ACTIVE.txt`.

| Trimestre | Resultado | Se cumple cuando | Depende de | Origen |
| --- | --- | --- | --- | --- |
| Por definir | Primera actualizacion controlada de un proyecto real | El proyecto sigue controlado, auditable y recuperable | Que Pablo elija el proyecto; hoy la eleccion esta diferida | `BL-PROD-001` |
| Por definir | Guia de uso del actualizador para una persona | Alguien no tecnico lo ejecuta y se recupera sin leer codigo | Secciones 01 a 12 aceptadas; A a D esperan evidencia de un proyecto real | `BL-PROD-003` |
| Por definir | Demostracion de 5 a 10 minutos para gerencia | Una persona no tecnica entiende el valor, los controles y la recuperacion | `BL-PROD-001` | `BL-PROD-002` |
| Por definir | Proceso para producir paquetes de actualizacion reales | Los paquetes son reproducibles, trazables y se pueden consumir | `BL-PROD-003` | `BL-PROD-004` |
| Por definir | Decision de beta | Hay un si, un si con condiciones o un no, por escrito | Las cuatro anteriores | `BL-PROD-005` |

**Decide Pablo antes de aprobar:**

1. Si estas cinco siguen comprometidas. Vienen de la ruta del actualizador, que el roadmap vigente
   declara planificada, no cancelada, y a la vez "no es el foco actual" (seccion 15.3).
2. Si el paquete `skillsmachine-core` reemplaza a esa ruta. Los dos distribuyen Skills a los
   proyectos, y no hay una decision que diga como conviven.
3. El trimestre de cada una que quede.

## 3. Lo que se decidio no hacer

| No se hace | Fuente |
| --- | --- |
| Depender de una IA pagada para las operaciones centrales | `00_HUMAN/HUMAN.OPERATING.MODEL.txt`, `AI_ASSISTANCE` |
| Modificar proyectos externos de forma autonoma | El mismo archivo, `WHAT_IT_IS_NOT` |
| Reemplazar a Wings4.0 en el gobierno del portafolio | El mismo archivo, `WHAT_IT_IS_NOT` |
| Volver a crear WhoAmI como documento de identidad | El mismo archivo, `MB-SM-077D` |
| Repartir las Skills copiando archivos en cada proyecto | `ADR-0002` |
| Mantener dos documentos por tema, uno para la IA y otro para la persona | `ADR-0005` |

**Diferido, que no es lo mismo que descartado:** el lote B1 de seguridad en ejecucion
(`BL-PROD-015`), el adaptador LangGraph (roadmap vigente, seccion 1), la alineacion de terminos
(`BL-PROD-008`) y la revision del peso del andamiaje (`BL-PROD-009`).

## 4. Que salio del roadmap vigente

| Contenido | Donde corresponde |
| --- | --- |
| Rama, HEAD, staging, commits, "usted esta aqui" y proxima accion | BATON |
| Autoridad, roles y modelo R1 | `00_HUMAN/HUMAN.AI.WORKFLOW.txt` y `HUMAN.OPERATING.MODEL.txt` |
| Los cinco grafos candidatos | `02_IDEAS`, porque el propio texto los llama candidatos |
| Lineas de trabajo, hitos y matriz de implementacion | `02_IDEAS/PRODUCT/PROJECT.BACKLOG.ACTIVE.txt` |
| Identificadores de tareas y registro tecnico | `90_ARCHIVE` |

Nada de eso se movio. Si se aprueba este borrador, hay que comprobar que cada parte ya este en su
destino antes de reemplazar el archivo vigente.

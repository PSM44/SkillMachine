# Catalogo de estructura de un proyecto

- aprobado: 2026.12.27.01.20
- skill: arquitectura-de-proyecto
- fuente: 20261222_PROJECT_FOLDER_STARTER.KIT, mas las reglas de
  `16_SOURCES/SKILLS/01.SKILLS/SKILL.PROJECT_INFORMATION_ARCHITECTURE.txt` (solo en SkillsMachine)

Este catalogo dice que carpetas y archivos puede tener un proyecto, que va en cada uno y, sobre
todo, que NO va. Esa ultima parte es la que evita el error mas comun: contenido correcto en el
archivo equivocado.

## Como se lee

El catalogo es el **maximo logico**: todo lo que un proyecto podria llegar a tener. Lo que se
crea al nacer es el **minimo fisico**. La excepcion es el propio root de SkillsMachine, que
materializa el arbol completo a pedido de su dueño, para que sirva de referencia viva: ver
`decisiones/ADR-0007-arbol-completo-visible.md`. Una carpeta se materializa cuando tiene tres artefactos
reales y duraderos, o cuando un limite duro lo obliga: autoridad, seguridad, permisos, interfaz
operativa, separacion entre fuente y generado, o ciclo de vida propio.

Cinco reglas mandan sobre todo lo demas:

1. Un tema tiene una sola autoridad canonica. Si el mismo contenido esta en dos lugares, uno de
   los dos esta mal.
2. `01_SKILLS` es local al proyecto. `02_IDEAS/SKILLS_PROPOSED` es donde se proponen las
   transversales, que viven en SkillsMachine y llegan como paquete instalado.
3. `09_PROJECT_INVENTORY` mira hacia adentro. `17_TECH_RADAR` mira hacia afuera.
4. Las capsulas son proyecciones para una audiencia, nunca la fuente canonica.
5. Los respaldos completos viven fuera del root del proyecto.

## Los archivos minimos de cualquier proyecto

Estos no pueden faltar, aunque el proyecto sea de una persona y una semana.

| Archivo | Donde | Que va | Que NO va |
| --- | --- | --- | --- |
| `README.md` | raiz | Que es el proyecto, en cinco lineas, y donde empezar a leer | Documentacion de uso, que va en 08 |
| `PROJECT_INDEX.md` | raiz | Que carpeta tiene cada cosa, y las reglas de arbitraje | Estado del trabajo, que va en el BATON |
| `PRODUCT_LAYER_0.md` | `00_HUMAN/` | El resultado que se persigue, el primer entregable y los limites de inversion | Como se implementa, que va en 02 o en 08 |
| `ROADMAP.md` | `00_HUMAN/` | El rumbo comprometido, por mes o trimestre, y lo que se decidio no hacer | El plan de la tarea de hoy, y las ideas sin comprometer |
| BATON | `03_CONTINUITY/BATON/` | Estado real de ahora: rama, HEAD, tarea activa, bloqueos, siguiente paso | Historia, decisiones y doctrina |
| `DECISIONS/` | `00_HUMAN/` | Una decision por archivo, con fecha, alternativas descartadas y consecuencia | La discusion previa, que va en `02_IDEAS` |
| `CONSTRAINTS/` | `00_HUMAN/` | Lo prohibido y los limites que no se cruzan | Preferencias de estilo |
| `QUESTIONS_N_A/` | `00_HUMAN/` | Preguntas abiertas al humano y sus respuestas, fechadas | Lo ya respondido que ya es decision |
| Inventario | `09_PROJECT_INVENTORY/CURRENT/` | La descripcion determinista del disco, generada | Conclusiones y propuestas de arreglo |
| `.gitignore` | raiz | Lo generado, lo pesado y lo que no se publica | Secretos: esos no se escriben nunca, ni ignorados |

## Desambiguacion: los seis pares que mas se confunden

| Si tenes esto en la mano | Va en | No va en | Por que |
| --- | --- | --- | --- |
| El rumbo del producto por mes o trimestre | `00_HUMAN/ROADMAP.md` | `02_IDEAS`, el BATON | Es compromiso, no idea ni estado |
| El plan de pasos de la tarea de ahora | el BATON, en `03_CONTINUITY` | `ROADMAP.md` | Vive y muere con la sesion |
| Una idea que todavia nadie comprometio | `02_IDEAS/<tema>/` | `ROADMAP.md` | El roadmap solo lleva lo comprometido |
| Lo que se decidio y por que | `00_HUMAN/DECISIONS/` | `04_MEMORY`, 08 | La decision es autoridad, la memoria es apoyo |
| Lo que la IA produjo en una sesion | `21_IA_HISTORY/` | `04_MEMORY` | La historia es cruda, la memoria es curada |
| Que hay en el disco hoy | `09_PROJECT_INVENTORY/CURRENT/` | 08, el BATON | El inventario describe, no interpreta |

Dicho en una frase, para la confusion que mas ha costado: **el ROADMAP lleva solo lo que ya se
comprometio hacer, con fecha gruesa, y nunca el plan de la tarea en curso ni lo que se esta
conversando.** El plan de la tarea va en el BATON, porque muere con la sesion. Lo que se esta
conversando y aun no se decide va en `02_IDEAS`, hasta que una decision lo sube al roadmap o lo
descarta por escrito. Ver `decisiones/ADR-0006-donde-vive-el-roadmap.md`.

## Las 25 carpetas, una por una

Cada entrada dice para que es, que subcarpetas tiene, y el error que se comete con ella.

### 00_HUMAN
Autoridad humana. Es lo primero que se lee y lo unico que gana sobre el resto.
Subcarpetas: `APPROVALS`, `CONSTRAINTS`, `DECISIONS`, `QUESTIONS_N_A`. Archivos:
`PRODUCT_LAYER_0.md`, `ROADMAP.md`.
No va aca: analisis, documentacion de uso, estado de la sesion.
Error tipico: escribir aca el resultado de un trabajo. Aca va lo que se quiere y lo que se
permite, no lo que se hizo.

### 01_SKILLS
Skills locales de este proyecto, las que no sirven en ningun otro.
Subcarpetas: `ACTIVE`, `DEPRECATED`, `LOCAL`.
No va aca: las transversales, que llegan instaladas como paquete desde SkillsMachine.
Error tipico: copiar una transversal aca. La copia envejece sola y nadie sabe que version corre.

### 02_IDEAS
Lo que se esta pensando y todavia no se comprometio.
Subcarpetas: `AI_MCP`, `ARCHITECTURE`, `BUSINESS_MODEL`, `DATA`, `MIGRATION`, `PRODUCT`,
`RESEARCH`, `SKILLS_PROPOSED`.
No va aca: lo ya decidido, que sube a `00_HUMAN/DECISIONS` o al roadmap.
Error tipico: dejar una idea aca despues de decidirla, y que convivan dos versiones del rumbo.

### 03_CONTINUITY
Como se retoma el trabajo en frio y como se traspasa.
Subcarpetas: `BATON`, `HO1`, `MR0`, `RECOVERY`.
No va aca: historia, ni documentacion.
Error tipico: dejar que el BATON crezca con bloques antiguos hasta volverse un archivo historico.
El BATON es un arranque: lo viejo se poda.

### 04_MEMORY
Memoria durable y curada: lo que hay que recordar entre sesiones.
Subcarpetas: `DECISIONS`, `PRODUCT`, `PROJECT`, `RECOVERY`.
No va aca: lo crudo de cada sesion, que va en 21.
Error tipico: usarla como diario. La memoria es corta y curada, o no se lee.

### 05_AI_MODELS
Que modelos se evaluaron, cuales se aprobaron y por que.
Subcarpetas: `APPROVED`, `CANDIDATES`, `EVALUATIONS`, `REJECTED`.
No va aca: la eleccion de modelo para una tarea puntual, que es una decision de sesion.
Error tipico: mantener un modelo como aprobado sin volver a medirlo al cambiar de version.

### 06_AI_HARNESS
Lo mismo, para los entornos y orquestadores que ejecutan la IA.
Subcarpetas: `APPROVED`, `CANDIDATES`, `EVALUATIONS`, `REJECTED`.
No va aca: los modelos.
Error tipico: adoptar un harness porque instala bien, sin probarlo contra el flujo real.

### 07_PRODUCT
Lo que se entrega: la release vigente y las anteriores.
Subcarpetas: `PACKAGING`, `RELEASE_CURRENT`, `RELEASES_ARCHIVE`.
No va aca: el codigo fuente, que esta en 16.
Error tipico: editar a mano algo que produjo el empaquetado.

### 08_DOCUMENTATION
Documentacion durable, con su mapa de contenido.
Subcarpetas: `00_MAP_OF_CONTENT`, `01_USER`, `02_ARCHITECTURE`, `03_ENGINEERING`,
`04_REFERENCE`, `05_RESEARCH`.
No va aca: decisiones, estado, ni inventario.
Error tipico: documentar algo que todavia cambia todos los dias. Eso sigue en 02.

### 09_PROJECT_INVENTORY
Que hay realmente en el disco, generado y comparable entre corridas.
Subcarpetas: `CURRENT`, `HISTORY`, `RULES`.
No va aca: interpretacion ni propuestas.
Error tipico: cargar el inventario completo en una sesion. Se carga el indice.

### 10_RAW_DATA
Datos crudos, importados o sinteticos.
Subcarpetas: `IMPORT`, `REJECTED`, `SAMPLES`, `SYNTHETIC`.
No va aca: datos ya procesados, ni resultados.
Error tipico: trabajar directo sobre el crudo y perder la version original.

### 11_EVIDENCE
Pruebas de que algo ocurrio: auditorias, aceptaciones, releases.
Subcarpetas: `ACCEPTANCE`, `AUDITS`, `MANDATES`, `RELEASES`, `SECURITY`.
No va aca: las pruebas automaticas, que estan en 14.
Error tipico: confundir evidencia con calidad. La evidencia es el registro, no el test.

### 12_SUBPROJECTS
Subproyectos con alcance propio, que podrian vivir solos.
No va aca: modulos del mismo producto, que van en 16.
Error tipico: crear un subproyecto para no decidir si algo es parte del producto o no.

### 13_SECURITY
Modelo de amenazas, dependencias, cadena de suministro y politica de secretos.
Subcarpetas: `DEPENDENCIES`, `DISCLOSURE`, `SECRETS_POLICY`, `SUPPLY_CHAIN`, `THREAT_MODEL`.
No va aca: los secretos. Nunca, en ninguna carpeta.
Error tipico: escribir un ejemplo con una clave real.

### 14_QUALITY
Pruebas, defectos, matriz de pruebas y benchmarks.
Subcarpetas: `ACCEPTANCE`, `BENCHMARKS`, `DEFECTS`, `HARNESS`, `TESTS`, `TEST_MATRIX`.
No va aca: la evidencia firmada, que va en 11.
Error tipico: silenciar o saltar una prueba para que pase.

### 15_CONFIG
Configuracion canonica, por entorno, con sus esquemas y plantillas.
Subcarpetas: `CANONICAL`, `ENVIRONMENTS`, `POLICIES`, `SCHEMAS`, `TEMPLATES`.
No va aca: valores secretos. Van en variables de entorno.
Error tipico: dos archivos de configuracion con la misma autoridad.

### 16_SOURCES
La implementacion.
Subcarpetas: `build`, `examples`, `src`, `tests`.
No va aca: lo empaquetado, que va en 07.
Error tipico: mezclar fuente y generado en la misma carpeta.

### 17_TECH_RADAR
Lo que pasa afuera: tecnologias, productos, estandares y competidores.
Subcarpetas: `COMPETITORS`, `PRODUCTS`, `STANDARDS`, `TECHNOLOGIES`, y `TECH_ARENA` con
`ADOPTED`, `BENCHMARKS`, `CANDIDATES`, `EVALUATIONS`, `REJECTED`, `WATCH`.
No va aca: lo propio del proyecto, que esta en 09.
Error tipico: dejar una tecnologia en observacion para siempre, sin fecha de revision.

### 18_TOOLS
Herramientas del propio proyecto.
Subcarpetas: `MAINTENANCE`, `MIGRATION`, `PROJECT`, `VALIDATION`.
No va aca: scripts de un solo uso, que son temporales y desechables.
Error tipico: dejar un script de migracion como herramienta permanente.

### 19_CAPSULES
Proyecciones para una audiencia concreta.
Subcarpetas: `C_COMPANY`, `C_PSM_PORTFOLIO`, `C_PUBLIC`.
No va aca: nada que no exista ya en otra carpeta. Una capsula nunca es la fuente.
Error tipico: corregir en la capsula y no en el original.

### 20_AUTOMATION
Lo que corre solo: integracion continua, flujos, tareas y horarios.
Subcarpetas: `CI_CD`, `SCHEDULES`, `TASKS`, `WORKFLOWS`.
No va aca: la configuracion del producto, que esta en 15.
Error tipico: automatizar un paso que todavia necesita criterio humano.

### 21_IA_HISTORY
Historia cruda del desarrollo asistido: prompts, sesiones, resultados y decisiones de la IA.
Subcarpetas: `DECISIONS`, `PROMPTS`, `RESULTS`, `SESSIONS`.
No va aca: la memoria curada, que esta en 04.
Error tipico: cargarla para reconstruir contexto. Para eso esta el BATON.

### 90_ARCHIVE
Historia util que ya no esta en uso. Sale de la ruta de carga y se queda disponible.
No va aca: lo que todavia se usa.
Error tipico: archivar sin dejar dicho por que, y volver a discutirlo en seis meses.

### 98_LEGACY
Lo heredado que se mantiene por compatibilidad.
Subcarpetas: `DOCUMENTATION`, `SOURCE`, `STRUCTURE`, `TOOLS`.
No va aca: lo que ya nadie necesita, que va a 90 o a 99.
Error tipico: construir encima de lo heredado sin declarar la deuda.

### 99_QUARANTINE
Lo que espera revision o borrado.
Subcarpetas: `PENDING_DELETION`, `PENDING_REVIEW`.
No va aca: nada por tiempo indefinido. Cada entrada tiene fecha de revision.
Error tipico: usarla como basurero y nunca vaciarla.

## Cuando una carpeta se cierra

Una carpeta materializada no se colapsa automaticamente porque bajo de tres archivos. Se cierra
cuando su tema dejo de existir, y entonces su contenido se mueve a `90_ARCHIVE` con una linea
que diga por que. Mover contenido existente exige plan escrito: archivos, referencias,
manifiestos, scripts, impacto en git, vuelta atras y validacion.

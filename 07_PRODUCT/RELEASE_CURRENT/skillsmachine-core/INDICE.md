# Indice del nucleo transversal

Generado por scripts/Build-Indice.ps1. No editar a mano.
El control de documentos es la fecha y hora de aprobacion, formato yyyy.mm.dd.HH.mm.

Skills: 16. Decisiones: 8.

## Skills

| Skill | Aprobado | Estado | Evaluacion | Lineas |
| --- | --- | --- | --- | --- |
| [feedback-critico](skills/feedback-critico/SKILL.md) | 2026.12.26.20.03 | VIGENTE | PENDIENTE | 46 |
| [inventario-del-proyecto](skills/inventario-del-proyecto/SKILL.md) | 2026.12.26.20.03 | VIGENTE | PENDIENTE | 47 |
| [arquitectura-de-proyecto](skills/arquitectura-de-proyecto/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 57 |
| [continuidad-de-sesion](skills/continuidad-de-sesion/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 52 |
| [ejecucion-de-scripts](skills/ejecucion-de-scripts/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 51 |
| [git-staging-explicito](skills/git-staging-explicito/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 52 |
| [inicio-de-proyecto](skills/inicio-de-proyecto/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 50 |
| [intercambio-con-ia](skills/intercambio-con-ia/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 51 |
| [mejora-de-skills](skills/mejora-de-skills/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 52 |
| [problemas-e-incidentes](skills/problemas-e-incidentes/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 50 |
| [seguridad-y-secretos](skills/seguridad-y-secretos/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 52 |
| [seleccion-de-modelo](skills/seleccion-de-modelo/SKILL.md) | 2026.12.27.03.37 | VIGENTE | PENDIENTE | 51 |
| [verificacion-y-entrega](skills/verificacion-y-entrega/SKILL.md) | 2026.12.27.03.37 | CANDIDATO | PENDIENTE | 52 |
| [ejecucion-multifrente](skills/ejecucion-multifrente/SKILL.md) | PENDIENTE | CANDIDATO | PENDIENTE | 50 |
| [exploracion-de-skills](skills/exploracion-de-skills/SKILL.md) | PENDIENTE | CANDIDATO | PENDIENTE | 74 |
| [forma-de-trabajo](skills/forma-de-trabajo/SKILL.md) | PENDIENTE | CANDIDATO | PENDIENTE | 52 |

## Decisiones

| Decision | Aprobado |
| --- | --- |
| [ADR-0001 Stage explicito, archivo por archivo](decisiones/ADR-0001-stage-explicito.md) | 2026.12.26.20.03 |
| [ADR-0002 El nucleo transversal se distribuye como paquete, no se copia](decisiones/ADR-0002-nucleo-como-paquete.md) | 2026.12.26.20.03 |
| [ADR-0003 El control de documentos es por fecha y hora de aprobacion](decisiones/ADR-0003-fecha-de-aprobacion.md) | 2026.12.26.20.03 |
| [ADR-0004 Las reglas mecanicas se aplican con hooks, no con prosa](decisiones/ADR-0004-reglas-mecanicas-como-hooks.md) | 2026.12.26.20.03 |
| [ADR-0005 Un archivo por tema, con seccion para la IA y nota para el humano](decisiones/ADR-0005-un-archivo-por-tema.md) | 2026.12.26.20.03 |
| [ADR-0006 Donde vive el roadmap, y que no es un roadmap](decisiones/ADR-0006-donde-vive-el-roadmap.md) | 2026.12.27.01.20 |
| [ADR-0007 En este root, el arbol de 25 carpetas se materializa completo](decisiones/ADR-0007-arbol-completo-visible.md) | 2026.12.27.02.40 |
| [ADR-0008 El root adopta el estandar de carpetas, y eso cierra el ADR-0002](decisiones/ADR-0008-el-root-adopta-el-estandar.md) | 2026.12.27.03.10 |

## Cuando aplica cada skill

- **arquitectura-de-proyecto**: Decide que carpetas y archivos deben existir en un proyecto, cuando materializar una nueva y como nombrar rutas e identificadores. Usala al crear o reparar la estructura de un repositorio, al decidir donde va un artefacto nuevo, y al promover o retirar una carpeta. No la uses para el contenido interno de los archivos ni para el inventario, que es inventario-del-proyecto.
- **continuidad-de-sesion**: Abre, continua y cierra sesiones de trabajo sin perder contexto entre una y otra. Usala al retomar un proyecto en frio, al terminar una sesion, y cuando haya que dejar o leer el estado para quien siga. No la uses para dar de alta un proyecto nuevo ni para reconstruir el historial de chats.
- **ejecucion-de-scripts**: Entrega y ejecuta scripts de forma controlada por el humano, con salida final parseable. Usala cuando la IA deba producir un ejecutable en PowerShell, Bash, Python o Node, cuando un script sea largo para pegar en la terminal, o cuando haya que devolver evidencia de una corrida. No la uses para comandos sueltos de lectura ni para decidir que modelo usar.
- **ejecucion-multifrente**: Coordina un trabajo de varias partes sin vision de tunel: mira el resultado completo, separa las dependencias reales y avanza en paralelo lo que se puede. Tambien se llama NTV (No Tunnel Vision). Usala cuando un encargo tenga tres o mas partes, cuando algo quede bloqueado y haya que decidir que sigue, y al cerrar un trabajo de varios frentes. No la uses para una tarea corta de un solo paso ni para decidir si un resultado esta probado, que es verificacion-y-entrega.
- **exploracion-de-skills**: Trae la lista de skills de SkillsMachine y el metodo para acordar con el humano cuales usar, exportarlas y comprobar que llegaron. Tambien se llama SKILLS_EXPLORATION. Usala en un chat sin acceso a las carpetas ni el paquete instalado, cuando el humano pregunte que skills hay, y cuando cambie el tipo de trabajo. No la uses para crear o archivar skills, que es mejora-de-skills.
- **feedback-critico**: Revisa un documento, un plan, un prompt o una propuesta buscando fisuras, omisiones y riesgos, sin halagos ni relleno. Usala cuando se pida opinion o revision, antes de aprobar algo, y antes de escribir un prompt relevante. No la uses para depurar una falla tecnica ni para ejecutar el trabajo revisado.
- **forma-de-trabajo**: Fija como colaborar y comunicarse con el humano en este entorno: idioma, tono, cuando preguntar, como separar lo comprobado de lo supuesto y como reportar. Usala al empezar a trabajar con una IA que no conoce estas preferencias, al preparar un encargo o un reporte, y cuando el humano diga que la respuesta no le sirve asi. No la uses para revisar un documento, que es feedback-critico, ni para coordinar varios frentes, que es ejecucion-multifrente.
- **git-staging-explicito**: Prepara, confirma y publica cambios en git con stage explicito, archivo por archivo. Usala antes de cualquier git add, commit, push o merge, y cuando el worktree tenga cambios sin clasificar. No la uses para resolver conflictos de merge, reescribir historia, ni para operaciones de solo lectura como status, log o diff.
- **inicio-de-proyecto**: Da de alta un proyecto nuevo: define su primer resultado, sus limites de inversion y el conjunto minimo de skills y controles que va a usar. Usala cuando se crea un proyecto, cuando se inscribe uno existente en SkillsMachine, o cuando un proyecto no tiene HUMAN, BATON ni inventario. No la uses para retomar una sesion ya abierta ni para reparar la estructura de un repositorio existente.
- **intercambio-con-ia**: Prepara y entrega contexto y evidencia a una IA sin inundarla ni perder archivos. Usala cuando haya que subir contexto o resultados a un chat, cuando una entrega se deba partir en tandas, y cuando se use una carpeta temporal de intercambio. No la uses para decidir el contenido ni para publicar en el repositorio.
- **inventario-del-proyecto**: Describe el contenido real de un proyecto en disco de forma determinista y legible para humanos y para IA. Usala cuando haya que saber que hay en un repositorio, detectar deriva entre lo declarado y lo real, o preparar contexto antes de un cambio estructural. No la uses para interpretar negocio, sacar conclusiones ni decidir que se cambia.
- **mejora-de-skills**: Revisa, consolida y archiva las skills y controles que se estan usando, con datos de uso en vez de opinion. Usala al cerrar una sesion para anotar candidatos, cada cierta cantidad de sesiones para la revision completa, y cada vez que se cambia de modelo. No la uses para escribir una skill nueva desde cero sin haber revisado si ya existe una que la cubra.
- **problemas-e-incidentes**: Ataca un problema con metodo y registra lo aprendido, en vez de probar cambios al azar. Usala cuando algo falla, cuando un arreglo no funciona a la primera, y cuando el mismo error se repite. No la uses para feedback sobre un documento ni para decidir si una idea entra al alcance.
- **seguridad-y-secretos**: Mantiene el trabajo dentro del perimetro autorizado y las credenciales fuera del repositorio. Usala antes de escribir fuera del root, al manejar claves o datos sensibles, antes de cualquier borrado, y al verificar donde quedo realmente un archivo entregado. No la uses para permisos del sistema operativo ni para seguridad de un producto que se despliega.
- **seleccion-de-modelo**: Elige modelo, herramienta y modo de trabajo para una tarea, y controla el gasto. Usala al empezar una tarea que cuesta tokens o dinero, al evaluar una herramienta o un modelo local nuevo, y cuando convenga bajar de modelo. No la uses para ejecutar la tarea ni para decidir el alcance.
- **verificacion-y-entrega**: Comprueba con evidencia que un resultado funciona antes de declararlo listo, y que el archivo entregado es el que se probo. Usala antes de decir que algo pasa, al disenar una prueba o un control, y al entregar un archivo, paquete o version a otra persona. No la uses para buscar la causa de una falla, que es problemas-e-incidentes, ni para opinar sobre un documento, que es feedback-critico.


# Inventario de artefactos

- aprobado: 2026.12.26.20.03
- alcance: SkillsLake/01.SKILLS y GRCLake, que son los artefactos de autoridad del repositorio.

Total revisado: 66 artefactos. ARCHIVO: 3, CANDIDATO: 2, PENDIENTE: 1, REVISAR: 1, VIGENTE: 59.

## Que significa cada destino

- **VIGENTE**: se queda donde esta y una skill del paquete lo cita. El detalle no se duplica.
- **ARCHIVO**: sale de la ruta de carga. No se borra. Si hace falta, vuelve.
- **CANDIDATO**: idea registrada, no es canon, se decide en la proxima revision.
- **REVISAR**: sin uso registrado. Entra a la regla de los tres meses.
- **PENDIENTE**: incompleto en origen. O se escribe o se retira.

## Tabla

| Carpeta | Artefacto | Destino | Skill que lo cita | Nota |
| --- | --- | --- | --- | --- |
| SkillsLake/01.SKILLS | 02.SKILL.AGENT_EXECUTION_POLICY.txt | VIGENTE | ejecucion-de-scripts, problemas-e-incidentes | Secuencia de trabajo del agente. La regla de las tres fallas pasa a tener un solo dueno. |
| SkillsLake/01.SKILLS | 03.SKILL.SANDBOX_BOUNDARY.txt | VIGENTE | seguridad-y-secretos | Perimetro de mutacion y cuarentena. Parte mecanizada en el guardia de escritura. |
| SkillsLake/01.SKILLS | 04.SKILL.COST_CONTROL.txt | VIGENTE | seleccion-de-modelo | Dueno del corte por presupuesto. |
| SkillsLake/01.SKILLS | 05.SKILL.ROUTING_POLICY.txt | ARCHIVO | seleccion-de-modelo | Superada por la 27. Mantiene una doctrina de ruteo en conflicto. Sacar de la ruta de carga. |
| SkillsLake/01.SKILLS | 06.SKILL.WBS.txt | VIGENTE | arquitectura-de-proyecto | Identificadores y descomposicion. |
| SkillsLake/01.SKILLS | 07.SKILL.FILE_CONTENT.txt | VIGENTE | arquitectura-de-proyecto | Contenido minimo de cada tipo de archivo. |
| SkillsLake/01.SKILLS | 08.SKILL.PROBLEM_TROUBLE_INCIDENTS.txt | VIGENTE | problemas-e-incidentes | Dueno del metodo y del registro de problemas. |
| SkillsLake/01.SKILLS | 09.SKILL.RADAR.txt | VIGENTE | inventario-del-proyecto | Dueno del contrato de salidas del inventario. |
| SkillsLake/01.SKILLS | 10.SKILL.BATON.txt | VIGENTE | continuidad-de-sesion | Restaurada en esta sesion: estaba borrada del worktree y el BUILD habria fallado. |
| SkillsLake/01.SKILLS | 11.SKILL.HUMAN_README.txt | VIGENTE | continuidad-de-sesion | Restaurada en esta sesion por la misma razon. |
| SkillsLake/01.SKILLS | 12.SKILL.DRAG_AND_DROP.txt | VIGENTE | intercambio-con-ia | Protocolo de tandas. |
| SkillsLake/01.SKILLS | 15.SKILL.LOGGING_AUDIT.txt | VIGENTE | problemas-e-incidentes | Identificadores correlacionables. |
| SkillsLake/01.SKILLS | 16.SKILL.CHECKPOINT_ROLLBACK.txt | VIGENTE | git-staging-explicito | Punto de retorno antes de aplicar cambios. |
| SkillsLake/01.SKILLS | 17.SKILL.SECRETS_HANDLING.txt | VIGENTE | seguridad-y-secretos | Dueno del manejo de credenciales. |
| SkillsLake/01.SKILLS | 18.SKILL.DEV_ENV_MINIMAL.txt | REVISAR |  | Sin uso registrado. Candidata a archivo bajo la regla de los tres meses. |
| SkillsLake/01.SKILLS | 20.SKILL.PROJECT_BOOTSTRAP_POLICY.txt | VIGENTE | inicio-de-proyecto | Dueno del nacimiento fisico y de los tres artefactos minimos. |
| SkillsLake/01.SKILLS | 21.SKILL.OPERATIONAL_ARTIFACTS_POLICY.txt | VIGENTE | arquitectura-de-proyecto, intercambio-con-ia | Clases de artefacto operativo y su retencion. |
| SkillsLake/01.SKILLS | 22.SKILL.PROJECT_LIFECYCLE_POLICY.txt | VIGENTE | continuidad-de-sesion | Apertura, ejecucion y cierre. |
| SkillsLake/01.SKILLS | 24.SKILL.GRC.CONTINUE.MODELOS.LOCALES.txt | VIGENTE | seleccion-de-modelo | Continuidad con modelos locales. |
| SkillsLake/01.SKILLS | 25.SKILL.GRC.HUMAN_AI_COLLAB.txt | VIGENTE | feedback-critico | Es el archivo que las skills 26 y 26.1 citan con el nombre equivocado. Corregir la cita, no el archivo. |
| SkillsLake/01.SKILLS | 26.SKILL.GRC.CORE.txt | VIGENTE | feedback-critico | Nucleo de gobernanza del trato con la IA. |
| SkillsLake/01.SKILLS | 26.1_PROMPT.GRC.BASE.txt | ARCHIVO |  | Prompt base para pegar a mano. El paquete instalado lo reemplaza. |
| SkillsLake/01.SKILLS | 27.SKILL.MODEL_ROUTING_POLICY.txt | VIGENTE | seleccion-de-modelo | Dueno de la matriz de modelos y modos. |
| SkillsLake/01.SKILLS | 28.SKILL.BASH.WSL2.txt | VIGENTE | ejecucion-de-scripts | Figura en el registro global sin prefijo de ruta: corregir el registro. |
| SkillsLake/01.SKILLS | 29.SKILL.CLAUDE.WORD.PLUGIN.EFFICIENT.PROMPTING.txt | ARCHIVO |  | No es transversal: es de un producto concreto. Mover al proyecto que la usa. |
| SkillsLake/01.SKILLS | 29.SKILL.CRITICAL_FEEDBACK.txt | VIGENTE | feedback-critico | Dueno del formato de critica. Comparte el numero 29 con la anterior. |
| SkillsLake/01.SKILLS | 30.SKILL.PROMPT_ENGINEERING_DISCOVERY_CHALLENGE.txt | VIGENTE | feedback-critico | Descubrimiento y desafio previos al prompt. |
| SkillsLake/01.SKILLS | 31.SKILL.MARKDOWN_FILE_CREATION_SAFETY.txt | VIGENTE | ejecucion-de-scripts | Figura en el registro global sin prefijo de ruta: corregir el registro. |
| SkillsLake/01.SKILLS | 31.SKILL.PROFESSIONAL_RECOMMENDATIONS.txt | VIGENTE | feedback-critico | Sin registro ni menu. Comparte el numero 31 con la anterior. |
| SkillsLake/01.SKILLS | SKILL.ACCUMULATED_PROJECT_REGISTERS.txt | VIGENTE | mejora-de-skills | Registros acumulados del proyecto. |
| SkillsLake/01.SKILLS | SKILL.AI_AGENT_TOOL_GOVERNANCE.txt | VIGENTE | seleccion-de-modelo | Prueba de una herramienta contra el flujo real. |
| SkillsLake/01.SKILLS | SKILL.COMPACT_UPLOAD_PACK_EXECUTION.txt | VIGENTE | intercambio-con-ia | Dueno del paquete compacto. Sin registro ni menu. |
| SkillsLake/01.SKILLS | SKILL.GIT_STRUCTURAL_CHANGE_GOVERNANCE.txt | VIGENTE | git-staging-explicito | Dueno de la clasificacion de rutas y la reconciliacion por hash. |
| SkillsLake/01.SKILLS | SKILL.HUMAN_CONTROLLED_SCRIPT_EXECUTION.txt | VIGENTE | ejecucion-de-scripts | Dueno de la entrega controlada. |
| SkillsLake/01.SKILLS | SKILL.LOCAL_MODEL_CAPABILITY_TESTING.txt | VIGENTE | seleccion-de-modelo | Pruebas de capacidad de un modelo local. |
| SkillsLake/01.SKILLS | SKILL.MANIFEST.PATH_SEMANTICS.txt | VIGENTE | arquitectura-de-proyecto | Semantica de rutas en manifiestos. |
| SkillsLake/01.SKILLS | SKILL.POWERSHELL.INTERACTIVE_SAFETY.txt | VIGENTE | ejecucion-de-scripts | Modificada en el worktree. Es la base de como se escribieron los dos guardias. |
| SkillsLake/01.SKILLS | SKILL.PROJECT_INFORMATION_ARCHITECTURE.txt | VIGENTE | arquitectura-de-proyecto | Dueno unico de la arquitectura de informacion. |
| SkillsLake/01.SKILLS | SKILL.REGISTRY.ALIGNMENT_AFTER_MIGRATION.txt | VIGENTE | arquitectura-de-proyecto | Alineacion de registros tras mover contenido. |
| SkillsLake/01.SKILLS | SKILL.REPO.TEMP_ARTIFACT_MANAGEMENT.txt | VIGENTE | intercambio-con-ia | Clases de carpeta temporal. |
| SkillsLake/01.SKILLS | SKILL.SCRIPT_OUTPUT_AI_TAIL_CONTRACT.txt | VIGENTE | ejecucion-de-scripts | Dueno del bloque final parseable. Sin registro ni menu. |
| GRCLake/AA.CONSTITUTION | 00.README.md | VIGENTE | inicio-de-proyecto | Canon superior. No se consolida: se cita. |
| GRCLake/AA.CONSTITUTION | 01.CONSTITUTION.HUMAN.md | VIGENTE | inicio-de-proyecto | Canon superior, version para el humano. |
| GRCLake/AA.CONSTITUTION | 02.CONSTITUTION.AI.txt | VIGENTE | inicio-de-proyecto | Canon superior, version para la IA. |
| GRCLake/AA.CONSTITUTION | 03.OPERATING_CARD.HUMAN.md | VIGENTE | inicio-de-proyecto | Tarjeta operativa del humano. |
| GRCLake/AA.CONSTITUTION | 04.OPERATING_CARD.AI.txt | VIGENTE | inicio-de-proyecto | Tarjeta operativa de la IA. |
| GRCLake/AA.CONSTITUTION | 05.CONSTITUTION.OPERATING_BRIEF.AI.txt | VIGENTE | inicio-de-proyecto | Resumen operativo para la IA. |
| GRCLake/00.POLICIES | POLICY.NAMING.PATH_ID.txt | PENDIENTE | arquitectura-de-proyecto | Archivo vacio desde su creacion. O se escribe o se retira. |
| GRCLake/00.POLICIES | POLICY.OPERATIONAL_ARTIFACT_RETENTION_AND_HYGIENE.txt | VIGENTE | mejora-de-skills | Retencion e higiene. Da base a la regla de los tres meses. |
| GRCLake/00.POLICIES | POLICY.REPOSITORY.ARCHITECTURE.txt | VIGENTE | arquitectura-de-proyecto | Reglas locales de este repositorio. |
| GRCLake/01.CONTROLS | CONTROL.BETA_FUNCTIONALITY_GATE.txt | VIGENTE | inicio-de-proyecto | Compuerta de funcionalidad beta. |
| GRCLake/01.CONTROLS | CONTROL.REPOSITORY.ARCHITECTURE.VALIDATION.txt | VIGENTE | arquitectura-de-proyecto | Lo aplica Validate-System.ps1 en el pre-commit. |
| GRCLake/01.CONTROLS | CONTROL.SCRIPT_OUTPUT_AI_TAIL.txt | VIGENTE | ejecucion-de-scripts | Control del bloque final. |
| GRCLake/01.CONTROLS | GRC.AI_CODE_AGENT_SEQUENTIAL_WORKFLOW.txt | VIGENTE | problemas-e-incidentes | Un cambio por intento. |
| GRCLake/01.CONTROLS | GRC.COMPACT_UPLOAD_PACK_ONLY.txt | VIGENTE | intercambio-con-ia | Prohibe pedir logs crudos. |
| GRCLake/01.CONTROLS | GRC.CROSS_RUNTIME_EXECUTION_CONTRACT.txt | VIGENTE | ejecucion-de-scripts | Declaracion de runtime y shell. |
| GRCLake/01.CONTROLS | GRC.DRAGONFLYFOCUS.txt | VIGENTE | inicio-de-proyecto | Un frente activo a la vez. |
| GRCLake/01.CONTROLS | GRC.PROJECT_CONTEXT_IDENTITY.txt | VIGENTE | continuidad-de-sesion, seguridad-y-secretos | Validacion de identidad antes de tocar nada. |
| GRCLake/01.CONTROLS | GRC.SCRIPT_EXECUTION_STAGING.txt | VIGENTE | ejecucion-de-scripts | Escritura en carpeta temporal antes de ejecutar. |
| GRCLake/01.CONTROLS | GRC.SESSION_CLOSE_DIRTY_SCOPE_CONTROL.txt | VIGENTE | continuidad-de-sesion | Prohibe cerrar como limpio con worktree sucio. |
| GRCLake/01.CONTROLS | GRC.UNKNOWN_WORKTREE_STATE_HARD_STOP.txt | VIGENTE | git-staging-explicito | Parada dura ante estado desconocido. Mecanizado en parte por el guardia de comandos. |
| GRCLake/01.CONTROLS | GRC.USECASE_TEMP_UPLOAD_STAGING.txt | VIGENTE | intercambio-con-ia | Carpeta de intercambio plana y vaciada. |
| GRCLake/06.TEMPLATES | TEMPLATE.GRC.MVP.txt | VIGENTE |  | Plantilla para redactar un control nuevo. |
| GRCLake/99.CANDIDATES | GRC.GPT_UPLOAD_LOCK_CONTEXT_DELIVERY.CANDIDATE.txt | CANDIDATO | intercambio-con-ia | No es canon. Decidir en la proxima revision. |
| GRCLake/99.CANDIDATES | GRC.GUARDRAILS.CORE.CANDIDATE.txt | CANDIDATO | seguridad-y-secretos | No es canon. Su contenido se adelanta en parte con los dos guardias. |
| GRCLake | README.GRCLAKE.txt | VIGENTE |  | Indice del lake de controles. |

## Lo que no entra en esta tabla

- `90.USECASE/` es salida generada por BUILD.ps1 y no se edita a mano. La excepcion son
  `AI_PERSONALITY`, `ROOT_STRUCTURE` y `Transversal`, que contienen las skills escritas a mano
  entre octubre y diciembre de 2026, con duplicados entre si y versiones distintas del mismo tema.
  Ese bloque necesita una reconciliacion propia, que empieza por su archivo `00_RECONCILIACION`
  del 15 de diciembre. No se toco en este release.
- `old/` son 879 MB de corridas historicas del inventario, ignoradas por git. Es casi todo el peso
  del repositorio y lo primero que conviene sacar del root a un respaldo externo.
- `IA.History/` son 36 MB de documentos de referencia, ignorados por git. Solo metadatos.
- `99.LABS/` son experimentos y no son canon.

## Deuda identificada, en orden de costo

1. El registro global `GLOBAL.SKILL.VERSION.REGISTRY.json` cita `28.SKILL.BASH.WSL2.txt` y
   `31.SKILL.MARKDOWN_FILE_CREATION_SAFETY.txt` sin prefijo de ruta. Los archivos existen.
2. Las skills 26 y 26.1 dependen de `25.SKILL.HUMAN_AI_COWORK.txt`, que no existe. El archivo real
   es `25.SKILL.GRC.HUMAN_AI_COLLAB.txt`.
3. Numeros repetidos: dos skills con 29 y dos con 31. Tres skills sin registro ni menu.
4. Doctrina de ruteo en conflicto entre la 05 y la 27. Propuesta: archivar la 05.
5. `POLICY.NAMING.PATH_ID.txt` sigue vacia.
6. El BATON tiene 141 KB y bloques de HEAD antiguos. Sirve, pero hay que podarlo.
7. No existe registro de que skill se cargo en cada sesion, que es el dato que hace posible
   la revision periodica de `mejora-de-skills`.

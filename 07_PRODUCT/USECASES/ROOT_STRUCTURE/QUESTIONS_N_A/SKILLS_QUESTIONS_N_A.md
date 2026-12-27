---
name: questions-n-a
description: Capture historical project Q&A, preserve human decisions and rationale, and build cumulative traceable project consolidations without cross-project contamination.
version: 0.2.0
status: REVISION_20261213
---
# SKILLS_QUESTIONS_N_A

## 00 — Misión
Preservar la maduración de un proyecto mediante registros históricos Q&A y consolidados acumulativos, legibles por HUMAN e IA. No es FAQ, manual operativo, transcript inventado ni sustituto de contratos canónicos.

## 01 — Activación y alcance
Activar cuando HUMAN define, aclara, pregunta, cuestiona, acuerda, modifica o consolida alcance, arquitectura, criterios, metodología, restricciones, seguridad, datos, pruebas, operación, casos de uso o decisiones de un proyecto. También al preparar continuidad. Determinar PROJECT_ID, ROOT, autoridad y zona horaria desde evidencia. No mezclar proyectos. Los productos instrumentales tienen namespace y carpeta propios. Referencias entre proyectos solo como interfaces pertinentes, no importar decisiones ajenas.

## 02 — Ubicación y nombres
Destino: <PROJECT_ROOT>/00_HUMAN/QUESTIONS_N_A, o raíz documental específica autorizada del subproyecto.
Histórico: yyyymmdd.hh.mm_QUESTIONS_N_A_<PROJECT>.md.
Consolidado: yyyymmdd.hh.mm_QUESTIONS_N_A.CONSOL_<PROJECT>.md.
Fecha local real de creación; registrar zona horaria, fecha del evento separada. Si colisión, preservar existente y usar otro minuto real o agrupar en el mismo registro antes de sellarlo; nunca falsificar timestamp. No sobrescribir históricos. Entregar archivos separados por proyecto. Si no hay acceso a ROOT, entregar descargables con destino explícito.
Este archivo transversal se llama SKILLS_QUESTIONS_N_A.md. Para runtimes que exigen SKILL.md, adaptar wrapper en directorio correspondiente sin modificar la copia canónica; no asumir descubrimiento automático.

## 03 — Autoridad y estados independientes
Separar ejes:
- DECISION_STATUS: PROPOSED, OPEN, ACCEPTED, REJECTED, SUPERSEDED, DEPRECATED, CONFLICT, UNKNOWN.
- EVIDENCE_STATUS: DIRECT_SOURCE, RECONSTRUCTED, REPORTED, VERIFIED_WITH_SCOPE, NOT_VERIFIED, MISSING.
- IMPLEMENTATION_STATUS: NOT_ASSESSED, NOT_IMPLEMENTED, PARTIAL, IMPLEMENTED_REPORTED, VERIFIED_WITH_SCOPE, FAILED.
No convertir sugerencia de IA, silencio, plan, ejecución reportada o número de tests en aprobación HUMAN. Registrar aceptación explícita, fecha, alcance y fuente. Un acuerdo recuperado indirectamente requiere reconciliación antes de certificar. Una decisión posterior solo sustituye otra cuando el alcance y la autoridad están demostrados. Si contradicción no resuelta, CONFLICT y escalamiento específico. No asumir que la fecha más reciente gana.

## 04 — Flujo obligatorio
1. DISCOVER: identificar fuentes y permisos; inventariar históricos, consolidados, contratos y decisiones disponibles; abrir originales. No usar nombres de archivos como evidencia.
2. CAPTURE: registrar preguntas/respuestas reales, citas breves fieles y referencias exactas. Si reconstrucción, rotularla y distinguir paráfrasis de cita. No inventar conversación, fecha, autor o acuerdo.
3. CLASSIFY: asignar IDs estables por proyecto y tema; mantener alternativas, pros, contras, restricciones, dependencias, razones, criterios verificables, consecuencias y asuntos abiertos.
4. RECONCILE: comparar con última versión y contratos; deduplicar equivalentes sin perder procedencia; identificar supersession, contradicciones y cambios de alcance. Mantener alternativas rechazadas y fundamento.
5. CONSOLIDATE: integrar todo lo útil anterior más cambios válidos. No resumir hasta perder requisitos. Mantener el texto vigente suficientemente autocontenido y enlaces a cada histórico; sección de sustituidos y abiertos. No duplicar conversaciones completas innecesariamente.
6. VALIDATE: ejecutar controles de cobertura, autoridad, trazabilidad, integridad y aislamiento. Si no puede probarse cobertura completa, marcar parcial.
7. PUBLISH: crear nueva versión fechada; preservar versiones previas. Revisar con HUMAN cambios normativos. No alterar repositorios o Git fuera de autorización.
8. BOOTSTRAP: nueva sesión lee consolidado vigente, conflictos/pendientes, históricos relevantes y contratos antes de actuar; verifica estado runtime con evidencia actual, no por memoria.

## 05 — Plantilla histórica
```
# PROJECT — Registro de Q&A
PROJECT_ID=
CREATED_LOCAL=
TIMEZONE=
EVENT_DATE_OR_RANGE=
SOURCE_COVERAGE=
DOCUMENT_STATUS=
PREVIOUS_RECORD=
## PROJECT-QA-<ID> — Tema
Pregunta:
Respuesta:
Autor/fuente/fecha:
Contexto y problema:
Alternativas y pros/contras:
Criterios y restricciones:
Decisión y autoridad:
DECISION_STATUS=
EVIDENCE_STATUS=
IMPLEMENTATION_STATUS=
Rationale y consecuencias:
Requerimientos relacionados:
Criterios de aceptación verificables:
Supersedes / Superseded by:
Conflictos y pendientes:
Referencias exactas:
```
Si dato no disponible, UNKNOWN o NOT_APPLICABLE justificado. No rellenar campos con ficción.

## 06 — Plantilla consolidada
```
# PROJECT — QUESTIONS_N_A.CONSOL
PROJECT_ID=
CREATED_LOCAL=
PREVIOUS_CONSOL=
SOURCE_COVERAGE=
BASELINE_STATUS=
## 00 Índice, fuentes, alcance y autoridad
## 01 Identidad, propósito, qué es y qué no es
## 02 Stakeholders y autoridad
## 03 Requerimientos y restricciones
## 04 Arquitectura, interfaces, datos y métodos
## 05 Seguridad, operación y calidad
## 06 Casos de uso y criterios de aceptación
## 07 Decisiones vigentes con Q&A, rationale e IDs
## 08 Decisiones rechazadas/sustituidas con referencias
## 09 Conflictos, preguntas abiertas y dependencias
## 10 Estado de implementación y evidencia (separado del diseño)
## 11 Cambios respecto del consolidado anterior
## 12 Matriz de cobertura histórico → Q&A → requisito → prueba
```
Adaptar secciones al dominio; no inventar contenido para llenar una plantilla. El consolidado no aprueba decisiones automáticamente. Si existen múltiples candidatos vigentes, resolver autoridad y no seleccionar por fecha sola.

## 07 — Controles de calidad
QNA01 identidad y ruta del proyecto correctas.
QNA02 no mezcla de ámbitos.
QNA03 fuentes originales abiertas cuando disponibles; faltantes enumerados.
QNA04 cada registro tiene ID estable, procedencia y estado.
QNA05 cada aceptación tiene autoridad demostrada.
QNA06 cambios y sustituciones trazables, históricos intactos.
QNA07 ningún requisito vigente se pierde frente al consolidado previo.
QNA08 conflictos visibles y no resueltos por invención.
QNA09 criterios verificables separados de resultados.
QNA10 reportes no confundidos con evidencias.
QNA11 timestamps reales; reconstrucciones declaradas.
QNA12 enlaces y archivos comprobados, contenido legible.
QNA13 secretos y datos sensibles minimizados.
QNA14 ningún PASS sin prueba; coverage parcial declarado.
QNA15 prueba de bootstrap: lector independiente responde propósito, límites, criterios, decisiones y abiertos con referencias.
Si se automatiza, hashes SHA-256 de fuentes y registros, inventario determinista, checks de IDs, referencias, estados y diff de cobertura; no auto-hash ni modificación posterior de archivos sellados. Sin herramientas, no declarar checks ejecutados.

## 08 — Opciones de implementación
A. Markdown y revisión manual: inicio recomendado; bajo costo, riesgo de omisiones a escala.
B. Markdown + índice/validador determinista: siguiente paso; detectar IDs duplicados, enlaces rotos, pérdida de registros, conflictos estructurales. Requiere mantenimiento.
C. Registro estructurado SQLite/JSONL + proyección Markdown: futuro si volumen lo justifica; mayor complejidad y necesidad de autoridad única. No sustituir Markdown por vector DB como única fuente.
D. RAG/LLM para recuperar candidatos y detectar conflictos: complemento, no autoridad; exigir referencias, abstención ante falta de evidencia y revisión.

## 09 — Referencias históricas de diseño (heredadas de v0.1; no reverificadas en esta revisión)
- Mozilla ADR: https://mozilla.github.io/addons/adr/README.html
- Cambridge DevOps ADR: https://guidebook.devops.uis.cam.ac.uk/en/latest/explanations/development/architecture-decision-records/
- ISO/IEC/IEEE 29148:2018, requirements engineering: https://www.iso.org/standard/72089.html (referencia metodológica, no declaración de conformidad).
- ADR-E, 2026: https://researchers.unab.cl/en/publications/explainability-in-software-architectural-decisions-the-adr-e-fram/
- GADR, preprint 2026: https://arxiv.org/abs/2608.17694
- Evaluating LLMs for Detecting Architectural Decision Violations, preprint 2026: https://arxiv.org/abs/2602.07609
- A Text Mining and Classification Approach for Analyzing ADRs, preprint 2026: https://arxiv.org/abs/2609.07375
Los procedimientos aquí son adaptación propuesta, no estándar certificado.

## 10 — Salida terminal
PROJECT_ID, HISTORICAL_FILES_CREATED, CONSOL_FILE_CREATED, SOURCES_READ, SOURCES_MISSING, QA_COUNT, ACCEPTED_COUNT, OPEN_COUNT, CONFLICT_COUNT, SUPERSEDED_COUNT, COVERAGE_STATUS, VALIDATION_EXECUTED, BLOCKERS, HUMAN_DECISIONS_REQUIRED.
No inventar conteos. Entregar ubicación y enlaces verificables, cambios y limitaciones.


## 11 — Integración con continuidad y cambios controlados
QUESTIONS_N_A conserva preguntas, respuestas, alternativas, razones y acuerdos; no es un diario de comandos, informe de runtime ni aprobación de release. MR0 reconcilia resultados contra el consolidado y contratos; HO1 conserva siguiente trabajo y evidencia; MORCH referencia el consolidado vigente; BATON entrega contexto de proyecto a actor nuevo. Referenciar EVIDENCE y ROADMAP sin duplicarlos ni cambiar su autoridad. Registrar en histórico solamente una nueva pregunta, decisión, cambio de criterio, aclaración o aprendizaje que modifique conocimiento duradero; un fallo operativo solo pasa a Q&A si origina definición o criterio nuevo. No transformar un PASS reportado en respuesta normativa.

Para cada consolidación incluir SNAPSHOT_ID, PREVIOUS_CONSOL_ID/hash si observado, INPUT_HISTORY_SET y cobertura, CHANGE_REGISTER (added/updated/superseded/conflict/unchanged), DECISION_AUTHORITY_REF, REQUIREMENT_IDS, AFFECTED_GATES y evidencia vinculada. Verificar que cada ID vigente del consolidado anterior siga presente o tenga sustitución explícita con autoridad y motivo. No renumerar IDs históricos para ordenar; nuevas revisiones conservan ID del tema y añaden revision_id. Si un archivo histórico contiene varias preguntas, conservar localizador específico. Reconciliar estados con MR0 sin convertir MR0 en fuente automática de autorización. Al actualizar criterios, invalidar pruebas afectadas y dejar trazabilidad de por qué. Si el material recuperado es parcial, declarar qué fuentes faltan y no certificar exhaustividad. Crear nuevas versiones con los nombres aprobados; no sobrescribir.

## 12 — Controles adicionales
QNA16 separación entre maduración de diseño y estado operacional. QNA17 conservación de IDs y rastreo de sustituciones. QNA18 correspondencia entre criterios modificados y gates invalidados. QNA19 aislamiento de proyecto y raíz documental. QNA20 referencias externas comprobadas o explícitamente no verificadas. Aplicar contrato del validador transversal para las comprobaciones mecánicas y revisión semántica humana/independiente para equivalencias. Un cambio textual no equivale automáticamente a cambio de requisito.
## Contrato transversal de evidencia y aceptación

Aplicar `CONTINUITY_VALIDATOR_TRANSVERSAL_SKILL.md` cuando el dominio requiera continuidad o aceptación material. Mantener por separado: decisión (autoridad y alcance), ejecución (estado observado), evidencia (identidad y vigencia), resultado de prueba y aceptación (gate). Una transferencia, recomendación o informe no otorga autorización adicional. Un estado REPORTED_PASS no equivale a VERIFIED_WITH_SCOPE. Una prueba negativa puede esperar legítimamente un código distinto de cero; evaluar contra la expectativa predefinida de cada prueba, nunca transformar un fallo de aceptación positiva en PASS. No usar una etiqueta, cantidad de pruebas o hash aislado como prueba de corrección semántica.

Si una evidencia queda obsoleta, preservar su registro histórico e invalidar solo los controles afectados y sus dependientes; justificar qué puede reutilizarse. Una acción ya autorizada y reversible dentro del alcance puede ejecutarse sin nueva confirmación rutinaria. Las autorizaciones, políticas de plataforma y barreras de seguridad reales siguen vigentes.

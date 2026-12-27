---
name: skill-proposals-governance
description: Converts evidence-backed lessons into non-executable skill proposal dossiers in 02_IDEAS/SKILLS_PROPOSED for SkillsMachine, with deduplication, scope, evaluation cases, safety and promotion governance. Use for learning capture or skill improvement proposals; not for installing skills.
metadata:
  version: "1.0"
  status: "CANDIDATE_PENDING_APPROVAL"
  owner: "MORCH"
---
# SKILLS_PROPOSED — Skill transversal de gobernanza

## 00 — Misión
Transformar experiencias en insumos profesionales reutilizables para que SkillsMachine pueda crear, perfeccionar, combinar o rechazar Skills. No son Skills, prompts activos ni reglas de runtime. Separar aprendizaje observado, hipótesis y decisión normativa. No producir una propuesta por cada fallo menor; agrupar por capacidad y causa.

## 01 — Activación, roles y límites
MORCH prepara/reconcilia dossiers bajo HUMAN. RORCH entrega evidencia, defectos, métricas y sugerencias en evidencia operacional autorizada, no escribe catálogo ni propuestas por defecto. SkillsMachine procesa el dossier con autoridad explícita sobre su propio catálogo, no asume acceso ni permisos al proyecto origen. HUMAN aprueba cambios normativos y promoción, MORCH registra decisión. No instalar ni activar automáticamente. Aplicar cuando exista aprendizaje transferible, mejora de skill actual, nueva capacidad o evidencia de regresión.

## 02 — Ubicación y tipo
`<DOCUMENT_ROOT>/02_IDEAS/SKILLS_PROPOSED`. ID estable `SP-YYYYMMDD-NNN` o convención vigente. Un dossier por capacidad o cambio cohesivo; agrupar reglas relacionadas conservando sus IDs. Índice Markdown o JSON derivado con reconciliación y fuentes. Nunca utilizar `SKILL.md`, frontmatter de activación, código ejecutable autoactivado, instalación ni registro en descubrimiento de skills dentro de esta carpeta. Versionar revisiones y mantener histórico. Si el catálogo real no está accesible, `TARGET_UNVERIFIED` y propuesta de mapeo, no inventar IDs instalados.

## 03 — Contrato del dossier
Campos: proposal_id, revision, stage, title, owner, source_project (procedencia), evidence_refs, evidence_status, observed_problem, context, failure_mode, root_cause_status, transferable_hypothesis, target_existing_skill_or_candidate, change_type, overlap_and_conflicts, prerequisites, activation_and_nonactivation_scenarios, candidate_procedure, inputs/outputs, error_and_stop_rules, safety_boundaries, dependencies, positive/negative/adversarial_eval_cases, independent_oracle, expected_result, baseline, metrics, compatibility, migration_rollback, limitations, authority, references, decision. No incluir secretos ni datos de cliente sin autorización. Si falta información, marcar UNKNOWN con método de cierre. Fuente primaria y fuente secundaria diferenciadas. Propuestas deben ser suficientemente accionables para un especialista, no solo consignas.

## 04 — Pipeline
CAPTURE → SANITIZE → EVIDENCE_CHECK → GENERALIZE → DEDUP_AND_MAP → DESIGN_BRIEF → EVAL_PLAN → INTAKE_SKILLSMACHINE → IMPLEMENT_CANDIDATE → EVALUATE → HUMAN_REVIEW → AUTHORIZED_RELEASE → MONITOR/ROLLBACK.
Las primeras fases producen propuesta; implementación y release suceden fuera de SKILLS_PROPOSED y únicamente bajo autoridad de SkillsMachine/HUMAN. El productor de la propuesta no certifica su propia mejora.

## 05 — Triage y composición
Comparar biblioteca vigente, nombres, triggers, contratos, dependencias y reglas. Elegir CREATE, AMEND, MERGE, SPLIT, NO_CHANGE o REJECT. Preferir mejorar una capacidad existente cuando ya cubre el objetivo; crear nueva cuando haya grano y activación distintos. Resolver conflictos por autoridad/versión y registrar cambios. No reescribir todo ni perder capacidades previas. Conservar IDs históricos mediante mapping; no contar varios IDs como skills independientes. Evitar reglas absolutas derivadas de un caso particular.

## 06 — Evaluaciones
Definir criterios antes de implementar. Casos realistas positivos, negativos, no activación, límites, permisos, fallos y regresión. Baselines: sin candidata y versión previa (si existe), mismas condiciones de modelo/harness/budget; separar casos usados en tuning de holdout. Repetir según variabilidad y presupuesto. Capturar inputs, trace, outputs, versiones, hash, expected/observed, exit codes y cobertura. Medir outcome, proceso, seguridad, eficiencia, activación correcta y costo por tarea aceptada; no optimizar longitud por sí sola. Comparar entre proveedores cuando sea factible; no afirmar portabilidad sin probar. Criterios críticos fail-closed. Eval no ejecutado no es PASS. No inferir que un paper valida el entorno local.

## 07 — Estados
PROPOSED, NEEDS_EVIDENCE, TARGET_UNVERIFIED, TRIAGED, DUPLICATE_LINKED, ACCEPTED_FOR_DESIGN, CANDIDATE_IMPLEMENTED, EVALUATED_WITH_SCOPE, REJECTED, APPROVED_FOR_PROMOTION, PROMOTED, SUPERSEDED, ROLLED_BACK. Registrar fecha, autoridad, versión destino y evidencia. Estado de decisión separado de ejecución y evaluación. PROMOTED exige referencia a artefacto autorizado, aprobación, versión y pruebas; no basta una etiqueta. Archivar con motivos, no borrar historia.

## 08 — Entrega a SkillsMachine
Exportar solo candidatos pertinentes y sanitizados, índice y refs; adjuntar contrato de ingestión. SkillsMachine devuelve receipt por ID: target/version, decision, merge map, proposed delta, eval IDs y resultados, limitations, next action, authority. Formato interno adaptable al catálogo real; no inventar que su versión instalada acepta un schema específico. Cualquier adaptador debe verificarse con fixture y aprobación. La Skill candidata final seguirá el formato del runtime compatible (por ejemplo Agent Skills con SKILL.md, YAML metadata, referencias opcionales), en una ubicación de staging separada. Activación solo tras promoción.

## 09 — Calidad y seguridad
SPQ01 tipo correcto; SPQ02 procedencia explícita; SPQ03 problema y causa distinguidos; SPQ04 generalización razonada; SPQ05 target/dedup; SPQ06 triggers y no triggers; SPQ07 input/output y límites; SPQ08 casos evaluables; SPQ09 baseline; SPQ10 riesgos y seguridad; SPQ11 costos; SPQ12 compatibilidad/rollback; SPQ13 referencias resueltas o unknown; SPQ14 cero autoactivación; SPQ15 autoridad; SPQ16 retención de histórico; SPQ17 privacidad; SPQ18 receipt; SPQ19 independencia de evidencia; SPQ20 promoción comprobada. Esta es una especificación candidata, no certificación ejecutada.

## 10 — Integración y carga progresiva
ideas-governance captura oportunidades; PSM define roles; MR0/HO1/MORCH reconcilian experiencia; CONTINUITY_VALIDATOR valida evidencia; SkillsMachine administra ingeniería de skills; HUMAN autoriza promoción. Leer índice primero y dossier seleccionado después; no cargar todos los aprendizajes en cada sesión. Referencias públicas: https://agentskills.io/specification ; https://agentskills.io/skill-creation/evaluating-skills ; https://developers.openai.com/blog/eval-skills .

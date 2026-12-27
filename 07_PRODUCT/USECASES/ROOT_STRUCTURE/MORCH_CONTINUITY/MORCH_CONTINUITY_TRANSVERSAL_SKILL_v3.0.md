# MORCH_CONTINUITY.md — Transversal Continuity Skill
## Same-Orchestrator Session Continuity / Bootstrap Protocol

**Skill name:** MORCH_CONTINUITY  
**Scope:** Transversal.  
**Purpose:** Enable a new session of the same Meta-Orchestrator role to continue a project in <=2 iterations using a canonical bootstrap source, without reconstructing history from chat, temporary files, Drive searches or memory.  
**Version:** 2026-12-13 v3.0 — read-efficient and identity-aware edition (v2 + v1 NTV).

---

## 0. Core distinction

This skill governs **same-MORCH continuity**.

It is not BATON.

```text
MORCH_CONTINUITY = continuation of the same orchestration role using a compact canonical bootstrap.
BATON = transfer to a blank AI, external actor, or actor without project context.
```

A MORCH continuity artifact must be concise, machine-readable where possible, and optimized for fast re-entry.

A BATON artifact may be longer, more narrative and more self-contained.

---

## 1. Continuity target

A new MORCH session must reach an operational state in no more than 2 iterations.

Expected protocol:

```text
Iteration 1:
- HUMAN provides bootstrap pointer.
- MORCH reads the minimum bootstrap layer.
- MORCH returns PASS/PARTIAL/BLOCKED with current state, next DAG and gates.

Iteration 2:
- HUMAN selects a new front or authorizes a task if required; already authorized continuation may execute without waiting for a second confirmation.
```

If more than 2 iterations are required solely to recover context, record a continuity quality failure or missing-source blocker. Never fabricate context to meet the target. This is a measured objective, not guaranteed.

---

## 2. Read-efficiency policy

Do not read everything by default.

```text
READ_EFFICIENCY_POLICY=true
INDEX_FIRST=true
LAZY_LOAD=true
MINIMUM_SUFFICIENT_CONTEXT=true
```

Rules:

```text
1. Do not read all project files by default.
2. Do not read all skills by default.
3. Start with the bootstrap JSON and concise bootstrap card.
4. Read the manifest only if validation, drift or hashes are needed.
5. Read the active roadmap only when selecting, reviewing or changing a workstream.
6. Read a skill only when its domain is active or a rule conflict appears.
7. Give SPECIALIST bounded packets, not global context.
8. Prefer manifest/hash/status fields over full content.
9. Escalate to full read only on conflict, drift, verification failure or HUMAN request.
10. Never use “read everything” as a default continuity strategy.
```

---

## 3. Canonical bootstrap source hierarchy

Use the most stable canonical source available.

Default priority:

```text
1. Project-declared canonical bootstrap (local or remote); verify project identity and approved pointer.
2. Actual authorized local working state for operational truth, including relevant uncommitted/untracked work; reconcile with canonical baseline, not overwrite it.
3. BATON only if bootstrap unavailable or actor is blank.
4. Approved Drive/ZIP handoff as fallback.
5. Chat transcript / memory as last resort, explicitly reconstructed and partial.
```

Do not make `/mnt/data` or temporary attachments the canonical continuity source.

---

## 4. Required bootstrap files

A project using this skill should maintain the following files in its configured MORCH_ROOT:

```text
<MORCH_ROOT>/MORCH.json
<MORCH_ROOT>/MORCH.md
<MORCH_ROOT>/MORCH_MANIFEST.json
<MORCH_ROOT>/MORCH_START.md
```

Recommended optional index:

```text
<MORCH_ROOT>/MORCH_INDEX.json
```

Optional BATON:

```text
<BATON_ROOT>/BATON_LATEST.md
<BATON_ROOT>/BATON_LATEST.zip
```

---

## 5. Read layers

### Layer 0 — always read

Always read only:

```text
<MORCH_ROOT>/MORCH.json
<MORCH_ROOT>/MORCH.md
```

Purpose:

```text
- project identity;
- remote/head;
- active roadmap path;
- active skill index;
- NTV options;
- gates;
- next DAG;
- blockers.
```

### Layer 1 — read on drift or validation need

Read:

```text
<MORCH_ROOT>/MORCH_MANIFEST.json
<MORCH_ROOT>/MORCH_INDEX.json
```

Only if:

```text
- metadata drift exists;
- hash/file validation is needed;
- bootstrap fields conflict;
- active file paths need resolution.
```

### Layer 2 — read on workstream selection

Read active roadmap only when:

```text
- HUMAN asks to review/choose roadmap path;
- new workstream is selected;
- next DAG is unclear;
- current bootstrap refers to a roadmap decision.
```

### Layer 3 — read skill on demand

Read only the skill relevant to the active domain.

Examples:

```text
continuity issue -> MORCH_CONTINUITY skill
roadmap issue -> ROADMAP skill
cleanup issue -> cleanup/root-order skill if present
runtime issue -> runtime/backend skill if present
```

### Layer 4 — SPECIALIST packet

SPECIALIST receives:

```text
- bounded task;
- exact paths;
- required acceptance criteria;
- prohibitions;
- evidence requirements;
- at most the small set of source files needed.
```

SPECIALIST must not read global project history unless explicitly required.

---

## 6. MORCH.md requirements

`MORCH.md` is the concise human-readable continuity card.

Target length: 150–250 lines unless the project is exceptionally complex.

Required sections:

```markdown
# MORCH Bootstrap

## 1. Project identity
## 2. Authority model
## 3. Canonical branch/head
## 4. Active roadmap
## 5. Active skills/rules index
## 6. Current gates
## 7. NTV / active options
## 8. Prohibited actions
## 9. Next DAG
## 10. Read plan
## 11. New session response schema
```

It must not contain full history, long discussion, or duplicated roadmap content.

---

## 7. MORCH.json requirements

`MORCH.json` is the machine-readable continuity state.

Minimum schema:

```json
{
  "project": "",
  "bootstrap_type": "MORCH_CONTINUITY",
  "continuity_target_iterations": 2,
  "repo": {
    "remote": "",
    "branch": "",
    "head": "",
    "local_root": ""
  },
  "active_files": {
    "roadmap": "",
    "skills": [],
    "baton": ""
  },
  "read_plan": {
    "always_read": [],
    "read_on_drift": [],
    "read_on_workstream_selection": [],
    "skills_index": {}
  },
  "ntv_options": [],
  "current_gates": {},
  "next_gate_candidates": [],
  "forbidden_without_human": [],
  "status": ""
}
```

Rules:

```text
- JSON must be valid.
- Use compact fields.
- Avoid prose.
- Do not include long transcripts.
- Do not include stale heads without marking them stale/reported.
- Include read_plan or point to MORCH_INDEX.json.
```

---

## 8. MORCH_INDEX.json requirements

Recommended schema:

```json
{
  "always_read": [
    "<MORCH_ROOT>/MORCH.json",
    "<MORCH_ROOT>/MORCH.md"
  ],
  "read_on_drift": [
    "<MORCH_ROOT>/MORCH_MANIFEST.json"
  ],
  "read_on_workstream_selection": [
    "<ACTIVE_ROADMAP>"
  ],
  "skills_index": {
    "continuity": [],
    "roadmap": [],
    "cleanup": [],
    "runtime": [],
    "evidence": [],
    "ux": [],
    "qa_ops": []
  }
}
```

---

## 9. MORCH_MANIFEST.json requirements

The manifest verifies critical files.

Minimum fields per file:

```json
{
  "path": "",
  "role": "",
  "sha256": "",
  "bytes": 0,
  "required": true
}
```

Manifest must cover at least:

```text
- <MORCH_ROOT>/MORCH.md
- <MORCH_ROOT>/MORCH.json
- active roadmap
- active project skills
- BATON if used
```

---

## 10. New MORCH response schema

A new MORCH session must respond with this schema first:

```text
BOOTSTRAP_STATUS=PASS|PARTIAL|BLOCKED
REMOTE_HEAD_OBSERVED=
ACTIVE_ROADMAP=
ACTIVE_SKILLS_INDEX=
NTV_OPTIONS=
CURRENT_GATES=
NEXT_DAG=
READ_PLAN=
BLOCKERS=
RECOMMENDED_NEXT_ACTION=
```

No long reconstruction unless `BOOTSTRAP_STATUS=BLOCKED`.

---

## 11. PASS / PARTIAL / BLOCKED criteria

### PASS

```text
- Layer 0 bootstrap files are readable.
- Current source identity observed or justified N/A for non-repository work; reported identity alone is not runtime verification.
- Active roadmap path identified, or justified N/A when no roadmap applies.
- Active skills index identified.
- Gates identified.
- Next DAG identified.
- No blocker prevents HUMAN from choosing next action.
```

### PARTIAL

```text
- Bootstrap readable but metadata drift exists.
- Some active files missing or stale.
- Remote/local discrepancy exists but continuity can proceed safely.
- Next action is limited to repair/reconciliation.
```

### BLOCKED

```text
- Bootstrap unavailable.
- Core state cannot be read.
- Active roadmap unavailable when essential to the proposed action.
- Gates unknown.
- Repository source cannot be trusted.
- Action would require guessing.
```

---

## 12. Metadata drift rule

Metadata drift is not always blocking.

Classify drift:

```text
NON_BLOCKING_METADATA_DRIFT:
- older local branch name but remote branch is verified;
- older reported head inside bootstrap but manifest/remote head are current;
- old note remains but current canonical fields are clear.

BLOCKING_METADATA_DRIFT:
- active roadmap conflict;
- multiple active roadmaps;
- gates inconsistent;
- relevant source or artifact identity mismatch affecting mandatory evidence;
- bootstrap points to missing files.
```

If drift is non-blocking, report it but continue.

---

## 13. Authorization rule

A bootstrap may identify gates but must not authorize them.

Required distinction:

```text
RECOMMENDED_NEXT_ACTION != AUTHORIZED_ACTION
```

Forbidden without explicit HUMAN authorization:

```text
- destructive file actions;
- source/runtime mutation;
- deploy/release;
- long autonomy tests;
- push/tag/freeze if project policy requires gate;
- external cost commitments;
- security-sensitive configuration changes.
```

---

## 14. Session closeout rule

Before ending a productive MORCH/RORCH session, update bootstrap when material state changed.

Closeout checklist:

```text
[ ] MORCH.md updated if state/gates/next DAG changed.
[ ] MORCH.json updated.
[ ] MORCH_INDEX.json updated if read plan changed.
[ ] MORCH_MANIFEST.json updated if tracked files changed.
[ ] Active roadmap update proposed, or applied only if authorized and materially changed.
[ ] BATON updated only when HUMAN requests or explicitly authorizes the blank-actor handoff update.
[ ] Commit/push status recorded according to project policy.
[ ] New-session bootstrap test recorded: actual independent receiving session when available; conceptual review separately labeled, never certified as actual.
```

If bootstrap is not updated:

```text
CONTINUITY_STATUS=LOCAL_OR_SESSION_ONLY
NEW_MORCH_EXPECTED_ITERATIONS=>2
```

If bootstrap is updated and visible in canonical source:

```text
CONTINUITY_STATUS=BOOTSTRAP_CANDIDATE_READY
NEW_MORCH_EXPECTED_ITERATIONS<=2
ACTUAL_BOOTSTRAP_TEST=NOT_VERIFIED_UNLESS_EXECUTED
```

---

## 15. Failure modes

Avoid:

```text
FAIL-001 Depending on /mnt/data for continuity.
FAIL-002 Reconstructing from long chat history.
FAIL-003 Treating Drive fallback as canonical when repo bootstrap exists.
FAIL-004 Confusing BATON with MORCH continuity.
FAIL-005 Producing huge bootstrap files.
FAIL-006 Hiding gates.
FAIL-007 Omitting next DAG.
FAIL-008 Not recording active roadmap/skills.
FAIL-009 Ignoring metadata drift.
FAIL-010 Spending more than 2 iterations just to recover context.
FAIL-011 Reading all skills by default.
FAIL-012 Reading full roadmap by default on every new session.
FAIL-013 Sending global project context to SPECIALIST by default.
```

---

## 16. Final rule

MORCH continuity is successful when the receiving session recovers the minimum sufficient canonical context, returns PASS/PARTIAL/BLOCKED with next gates/fronts and explicit authority, and can continue authorized work or await required HUMAN direction without unnecessary rediscovery.


## 17. Configurable roots, identity and versioning (MORCH-D001–D005)

```
PROJECT_ID=
PROJECT_ROOT=
DOCUMENT_ROOT=
CONTINUITY_ROOT=<DOCUMENT_ROOT>/03_CONTINUITY
MORCH_ROOT=<CONTINUITY_ROOT>/MORCH/<selected_snapshot>
BATON_ROOT=<CONTINUITY_ROOT>/BATON/<selected_snapshot>
HO1_ROOT=<CONTINUITY_ROOT>/HO1/<selected_snapshot>
MR0_ROOT=<CONTINUITY_ROOT>/MR0/<selected_snapshot>
CANONICAL_BOOTSTRAP_POINTER=
SOURCE_AUTHORITY=LOCAL|REMOTE|OTHER|UNKNOWN
```
Resolve real paths before reading or writing. Older 00_BOOTSTRAP/90_BATON layouts are valid legacy mappings if explicitly configured; do not move them automatically. Development and documentary roots may differ. Use existing authorized pointer; if absent, identify candidates by authority, scope and evidence, not newest filename alone. Preserve historical snapshots; update pointer atomically only when authorized and validated. Never assume Git exists, initialize it, create branches, pull or discard local changes without permission. Record Git head/branch/remote only if observed; no Git: source/document inventory and hashes. Track dirty and untracked relevant files. Manifest paths are relative to declared root, cover required generated files plus external references separately; no self-hash or invented external hashes.

## 18. Non-tunnel vision and bounded reading (MORCH-D006)

Retain useful v1 NTV fronts: cleanup/order, documentation/roadmap, skills/rules, product/UX, evidence/traceability, runtime/backend, QA/operations and project-specific fronts. Prioritize current authorized objective without erasing alternatives. Layer 0 must include critical gates, constraints, source identity, authority and next eligible task. Read scoped MR0, HO1, QUESTIONS_N_A.CONSOL and canonical contracts if state changed, gate/rule conflict exists or action requires them. Lazy loading never skips mandatory safety, authority or acceptance checks. Give specialists bounded packets and preserve integration ownership.

## 19. Reconciliation and operational readiness (MORCH-D007–D013)

Cross-check MR0/HO1/MORCH snapshot IDs, project identity, open/invalidation gates, source and artifact fingerprints. If mismatch, determine which claim each source is authoritative for. A newer filename does not prove truth or authority. Record conflicts; reopen affected gates, preserve valid unrelated evidence. Distinguish BOOTSTRAP_STATUS (context recovered), OPERATIONAL_READINESS (actual runtime/permissions/evidence) and AUTHORIZED_ACTION (actual HUMAN authority). An acceptable bootstrap can describe a failed product. Add fields to machine schema: snapshot_id, previous_snapshot, document_root, canonical_pointer, source_identity, evidence_pins, stale_evidence, conflicts, authorized_action, authority_ref, operational_readiness, observed_iteration_count, qna_baseline, last_durable_checkpoint. Values unknown unless observed. Continue previously authorized work without routine permission loops; recommendations cannot authorize new mutations, releases or protected operations. Use actual observed runtime and file states before executing. Read efficiency target is not permission to guess.

## 20. MORCH_START and actual receiving test (MORCH-D014)

MORCH_START tells recipient exact root and selected snapshot, read MORCH.json and MORCH.md first, return response schema plus SOURCE_IDENTITY_OBSERVED, OPERATIONAL_READINESS, AUTHORIZED_ACTION, CONFLICTS, ACTUAL_ITERATIONS. State fallback and prohibitions, preserve distinction BATON vs MORCH. Test with a fresh same-role session when available: give only canonical pointer and permitted minimal context, measure iterations, bytes/tokens if measurable, ability to answer objective, gates, authority, next task, open risks and stop rules. Record actual inputs, response, evidence and failure reasons. Conceptual simulation does not certify real continuity. Before session end/checkpoint update affected artifacts durably; do not rely on future closeout.
## Contrato transversal de evidencia y aceptación

Aplicar `CONTINUITY_VALIDATOR_TRANSVERSAL_SKILL.md` cuando el dominio requiera continuidad o aceptación material. Mantener por separado: decisión (autoridad y alcance), ejecución (estado observado), evidencia (identidad y vigencia), resultado de prueba y aceptación (gate). Una transferencia, recomendación o informe no otorga autorización adicional. Un estado REPORTED_PASS no equivale a VERIFIED_WITH_SCOPE. Una prueba negativa puede esperar legítimamente un código distinto de cero; evaluar contra la expectativa predefinida de cada prueba, nunca transformar un fallo de aceptación positiva en PASS. No usar una etiqueta, cantidad de pruebas o hash aislado como prueba de corrección semántica.

Si una evidencia queda obsoleta, preservar su registro histórico e invalidar solo los controles afectados y sus dependientes; justificar qué puede reutilizarse. Una acción ya autorizada y reversible dentro del alcance puede ejecutarse sin nueva confirmación rutinaria. Las autorizaciones, políticas de plataforma y barreras de seguridad reales siguen vigentes.

<!--
Skill package generated for transversal use.
Naming preserves the user's requested file names, including `Skiils`.
These documents are intended to be understandable by a blank AI agent and by a human collaborator.
-->
# MR0_Skiils.md — Integrated Management Review Skill

**Version:** 2.0 — Evidence Reconciliation | 2026-12-13

## 0. Skill identity

**Skill name:** MR.0 — Integrated Management Review  
**Abbreviation:** MR.0  
**Category:** Governance / management review / evidence reconciliation  
**Scope:** Transversal; not specific to NightShift or software.  
**Primary users:** Human decision-makers, project managers, AI assistants, orchestrators, analysts, technical leads, legal/finance/operations teams.  
**Core output:** A management-grade review that reconciles current truth, evidence, decisions, risks, roadmap impact, gates and next work.

## 1. Plain-language definition for humans

MR.0 is a structured review used to answer:

```text
Where are we really?
What is proven?
What is still uncertain?
What changed?
What decisions were made?
What risks remain?
What is blocked?
What can safely happen next?
Who must authorize the next step?
```

MR.0 is not a meeting summary and not a generic status report. It is a control artifact for keeping complex work honest and coherent.

Use MR.0 when a project has too many moving parts for informal memory to be reliable.

## 2. Technical definition for AI systems

For an AI system, MR.0 is a **fan-in reconciliation procedure**:

```text
inputs + evidence + decisions + risks + gates + roadmap
    -> reconciled current state
    -> readiness / no-go assessment
    -> next executable DAG
    -> authorization matrix
    -> handoff-ready management packet
```

The AI must distinguish:

- claim vs evidence;
- current state vs target state;
- recommendation vs authorization;
- completed vs partially completed;
- source-derived fact vs inference;
- active risk vs historical issue;
- decision vs suggestion;
- unknown vs pass.

## 3. When to use MR.0

Use MR.0 after or before:

1. A major milestone.
2. A long execution window.
3. A technical validation gate.
4. A legal or commercial decision gate.
5. A multi-party handoff.
6. A roadmap pivot.
7. A conflict between reports.
8. A release/deploy/freeze decision.
9. A high-cost or high-risk next step.
10. A context reset, new AI session or new responsible person.

Examples outside software:

- **Real estate closing:** reconcile PSA status, deposits, counsel comments, approvals, risks and next signatories.
- **Finance process:** reconcile funding memo, debt provider, board decisions, pending data and bank deliverables.
- **Academic project:** reconcile rubric, submitted work, professor feedback, next assignment and evidence.
- **Operations:** reconcile incidents, root cause, corrective actions, owner, deadline and risk.
- **AI autonomy project:** reconcile runs, commits, evidence, gates, authorization, runtime state and next DAG.

## 4. When not to use MR.0

Do not use full MR.0 for trivial tasks such as:

- one-off translation;
- short email drafting;
- simple calculations;
- isolated questions with no continuity impact.

For small tasks, use a simple answer or a short checklist. MR.0 is justified when coordination, evidence, risk or continuity matters.

## 5. Inputs required

Minimum inputs:

```text
PROJECT / MATTER =
DATE =
CURRENT OBJECTIVE =
LATEST KNOWN STATE =
AVAILABLE EVIDENCE =
OPEN DECISIONS =
RISKS / BLOCKERS =
REQUESTED NEXT STEP =
```

Optional but recommended:

```text
CANONICAL FILES =
COMMIT / VERSION / DOCUMENT REVISION =
OWNER / AUTHORITY =
DEADLINES =
BUDGET / COST CONSTRAINTS =
LEGAL / SECURITY / COMPLIANCE CONSTRAINTS =
```

If critical inputs are missing, recover authorized sources first; mark UNKNOWN and ask only indispensable questions. Continue safe independent work.

## 6. Evidence hierarchy

When sources conflict, prefer evidence relevant to the specific claim, with verified provenance, integrity, freshness, independence and scope. The following is a heuristic for operational claims, not a universal precedence over HUMAN authority or signed normative documents:

```text
1. Physical runtime/process/listener evidence.
2. Executable logs with timestamp, PID, exit code or transaction ID.
3. Durable state, checkpoint, manifest or signed document.
4. Test results / regression reports.
5. Git/document diff, SHA, tracked version.
6. Official email/document/source from responsible party.
7. Structured specialist report.
8. Narrative summary.
9. Memory or assumption.
```

Rules:

- Absence of evidence is not PASS.
- A confident statement is not evidence.
- A tool report is evidence only within its observed scope.
- If evidence is stale, say so.
- If the result depends on current public facts, verify externally.

## 7. Standard MR.0 structure

A complete MR.0 should include these sections:

```markdown
# MR.0 — Integrated Management Review

## 1. Executive status
## 2. Scope and authority
## 3. Current state
## 4. Evidence reviewed
## 5. Decisions accepted
## 6. Open decisions
## 7. Risks, blockers and unknowns
## 8. Readiness matrix
## 9. Roadmap impact
## 10. Active DAG / next work graph
## 11. Authorization matrix
## 12. Closed gates
## 13. Next eligible nodes
## 14. Handoff requirements
## 15. Terminal convergence statement
```

## 8. Readiness matrix template

```markdown
| Dimension | Status | Evidence | Gap | Next action |
|---|---:|---|---|---|
| Objective clarity | PASS/PARTIAL/FAIL | | | |
| Evidence sufficiency | PASS/PARTIAL/FAIL | | | |
| Legal/compliance | PASS/PARTIAL/FAIL | | | |
| Technical readiness | PASS/PARTIAL/FAIL | | | |
| Runtime/process readiness | PASS/PARTIAL/FAIL | | | |
| Rollback/abort path | PASS/PARTIAL/FAIL | | | |
| Owner/authority | PASS/PARTIAL/FAIL | | | |
| Cost/time constraints | PASS/PARTIAL/FAIL | | | |
| User acceptance | PASS/PARTIAL/FAIL | | | |
```

## 9. Authorization matrix template

```markdown
| Action | Current status | Who can authorize | Evidence required | Notes |
|---|---:|---|---|---|
| Read-only audit | Allowed / gated | | | |
| Evidence-only commit | Allowed / gated | | | |
| Source mutation | Allowed / gated | | | |
| Deletion / cleanup | Gated | | | |
| Deployment / release | Gated | | | |
| Long execution window | Gated | | | |
| Legal/commercial commitment | Gated | | | |
```

## 10. MR.0 output schema for AI

```text
TARGET=MR0_REVIEW
PROJECT=
DATE=
STATUS=
CURRENT_STATE=
PROVEN=
PARTIAL=
UNKNOWN=
CONFLICTS=
DECISIONS_ACCEPTED=
DECISIONS_OPEN=
RISKS=
BLOCKERS=
READINESS_MATRIX=
ROADMAP_IMPACT=
NEXT_DAG=
AUTHORIZATIONS_REQUIRED=
CLOSED_GATES=
NEXT_ELIGIBLE_NODES=
HANDOFF_REQUIRED=
TERMINAL_CONVERGENCE=
```

## 11. Quality criteria

An MR.0 is acceptable only if:

```text
- current state is explicit;
- evidence and claims are separated;
- uncertainty is preserved;
- decisions are explicit;
- risks are not buried;
- roadmap impact is visible;
- next actions are actionable;
- authorization boundaries are clear;
- no closed gate is advanced silently;
- a new person or AI can continue safely from it.
```

## 12. Common failure modes

Avoid:

1. Writing a polished narrative without evidence.
2. Turning MR.0 into a chronological diary.
3. Treating a recommendation as authorization.
4. Hiding partial failures.
5. Collapsing risks into “pending.”
6. Ignoring stale or conflicting sources.
7. Producing a roadmap with no current-state truth.
8. Producing a next step without owner or gate.
9. Using internal jargon without definition.
10. Omitting what must not be done.

## 13. Examples

### Bad MR.0 statement

```text
Everything looks good. We should continue to the next phase.
```

Problem: no evidence, no gate, no readiness matrix, no risk.

### Good MR.0 statement

```text
STATUS=PARTIAL_READY
Evidence confirms X and Y. Z remains unknown because source A and source B conflict.
Recommended next node is read-only audit before execution.
Execution remains gated by HUMAN authorization.
```

## 14. Relation to HO.1, ROADMAP and AI Dictionary

- **MR.0** reconciles current management truth.
- **HO.1** transfers minimum continuity to a new session/person/AI.
- **ROADMAP** defines direction, phases, dependencies and gates.
- **AI Dictionary** standardizes vocabulary and prevents role/term confusion.

MR.0 often produces updates for the other three.

## 15. Final rule

If the MR.0 cannot clearly answer “what is true, what is uncertain, what is next, and who can authorize it,” it is not complete.


## 16. Evidence reconciliation and conflict register (MR0-D001–D008)

For each material claim retain CLAIM_ID, requirement/decision ID, expected result, observed result, source and artifact identity, validator identity, execution ID/time, scope, limitations, freshness, independence and evidence reference. Record REPORTED, OBSERVED, VERIFIED_WITH_SCOPE, STALE, MISSING or CONFLICT explicitly. Verify a reported PASS against actual mandatory evidence; never inherit it by default. Read the applicable QUESTIONS_N_A.CONSOL and canonical requirements before assessing readiness; avoid treating implementation reports as new design decisions.

| CONFLICT_ID | Claim and source | Contradictory evidence | Impact / gate | Resolution owner | Status / next check |
|---|---|---|---|---|---|
| Example | Acceptance PASS | Mandatory positive validator exit 1 | Reopen acceptance and release | Integration owner | OPEN: reproduce exact mismatch |

Separate diagnostic hypotheses from established root cause. Reconcile numeric totals, counts, units, denominators, file inventory, time/period and version; do not sum overlapping populations. If a total conflicts with its components, mark CONFLICT and identify whether figures belong to the same run. Do not assume fraud or silently correct source data. Compare actual artifact and evidence identity: old source-level tests cannot certify a changed binary or a different package. Record invalidated gates, their downstream dependency closure, preserved evidence and revalidation scope. A release may be physically published yet not accepted.

## 17. Extended MR0 output and gate rules

Add to the existing schema: REPORTED_STATE, OBSERVED_STATE, RECONCILED_STATE, EVIDENCE_COVERAGE, CONFLICT_REGISTER, QUANTITATIVE_RECONCILIATION, INVALIDATED_GATES, AUTHORITY_SOURCE, QNA_BASELINE, ARTIFACT_IDENTITIES, MANDATORY_UNEXECUTED_CHECKS, PARTIAL_ACCEPTANCE_SCOPE, NEXT_SAFE_DAG. Distinguish gate status from progress status. Preserve explicit NTV fronts. Roadmap impact is a recommendation unless modification is authorized. A failed mandatory gate prevents integral acceptance even if many other nodes pass. Close only a scope actually demonstrated; state remaining blockers and who can authorize scope changes. If a gate depends on a positive validation, verify expected exit/result and output evidence; negative tests have their own predeclared expectation. Include contradictory report test where automation exists.
## Contrato transversal de evidencia y aceptación

Aplicar `CONTINUITY_VALIDATOR_TRANSVERSAL_SKILL.md` cuando el dominio requiera continuidad o aceptación material. Mantener por separado: decisión (autoridad y alcance), ejecución (estado observado), evidencia (identidad y vigencia), resultado de prueba y aceptación (gate). Una transferencia, recomendación o informe no otorga autorización adicional. Un estado REPORTED_PASS no equivale a VERIFIED_WITH_SCOPE. Una prueba negativa puede esperar legítimamente un código distinto de cero; evaluar contra la expectativa predefinida de cada prueba, nunca transformar un fallo de aceptación positiva en PASS. No usar una etiqueta, cantidad de pruebas o hash aislado como prueba de corrección semántica.

Si una evidencia queda obsoleta, preservar su registro histórico e invalidar solo los controles afectados y sus dependientes; justificar qué puede reutilizarse. Una acción ya autorizada y reversible dentro del alcance puede ejecutarse sin nueva confirmación rutinaria. Las autorizaciones, políticas de plataforma y barreras de seguridad reales siguen vigentes.

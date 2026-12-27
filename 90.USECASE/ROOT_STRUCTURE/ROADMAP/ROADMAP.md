# ROADMAP.md — Transversal Roadmap Skill

**Skill name:** ROADMAP  
**Scope:** Transversal.  
**Purpose:** Produce dependency-aware, visually inspectable roadmaps with phases, modules, gates, milestones, risks, evidence and next DAG.

---

## 0. Definition

A roadmap is not a task list, backlog, calendar, MR.0, HO.1 or runbook.

A roadmap explains:

```text
Where are we going?
Where are we now?
What must happen first?
What can happen in parallel?
What is blocked?
What is optional?
What requires approval?
How do modules connect?
Which module owns each workstream?
What is the next executable DAG?
```

Terminal rule:

```text
If the roadmap does not visually show what can safely happen next, what depends on what, which module owns the work, and what must not happen yet, it is not a roadmap; it is narrative.
```

---

## 1. Mandatory diagrams

A roadmap without diagrams is incomplete.

Every formal roadmap must include:

```text
1. Phase / timeline diagram
2. Module map
3. Dependency DAG
4. Gate / authorization map
```

For Markdown, Mermaid is preferred.

The phase / timeline requirement may be satisfied by a non-dated phase,
progression, or sequencing diagram when dates are not authorized or not
evidence-grounded. Do not invent deadlines, durations, capacity estimates, or
Gantt schedules. Use a Gantt/calendar view only when HUMAN explicitly requests
one and the estimates are sourced.

---

## 2. Mandatory IDs

Every module, phase, workstream, gate, milestone, decision and relevant dependency node must have a stable ID.

Default format:

```text
RM-[DOMAIN]-[NNN]
```

Rules:

```text
- IDs must be stable across versions.
- IDs must not be reused for another module.
- Deprecated IDs remain in the appendix or decision register.
- Every diagram must show IDs.
- Every table row must include IDs.
- Every task generated from the roadmap must reference the originating module ID.
- Canonical IDs and WBS IDs are semantic identifiers. Do not reuse or redefine
  an existing ID for a different deliverable; create a new stable ID for new
  controls or expanded work.
```

---

## 3. Required sections

```markdown
# ROADMAP

## 1. North Star
## 2. Current State
## 3. Target State
## 4. Strategy
## 5. Module Catalog
## 6. Diagrams
   6.1 Phase / Timeline Diagram
   6.2 Module Map
   6.3 Dependency DAG
   6.4 Gate / Authorization Map
## 7. Phases
## 8. Milestones
## 9. Dependencies
## 10. Gates and Authorizations
## 11. Risks and Assumptions
## 12. Parallelization Plan / DAG
## 13. Metrics and Evidence
## 14. Review Cadence
## 15. Change Rules
## 16. Next Actions
## 17. Decision Register
## 18. Appendix / Deprecated IDs
```

---

## 4. Module catalog schema

Every module must appear in the catalog before being used in diagrams or WBS.

```text
MODULE_ID=
MODULE_NAME=
TYPE=phase|workstream|gate|milestone|risk|dependency|decision
PURPOSE=
OWNER=
STATUS=
ENTRY_CRITERIA=
EXIT_CRITERIA=
DEPENDENCIES=
GATES=
EVIDENCE_REQUIRED=
RISKS=
NEXT=
```

Minimum table:

| Module ID | Name | Type | Status | Purpose | Exit evidence |
|---|---|---|---|---|---|
| RM-ROOT-001 | Root inventory | Workstream | Pending | Refresh file/folder inventory | Inventory JSON |
| RM-EVD-001 | Evidence model | Workstream | Pending | Define evidence | Evidence schema |
| RM-GATE-001 | Authorization gate | Gate | Pending | Prevent premature mutation | Explicit authorization |

---

## 5. Diagram templates

### 5.1 Phase / timeline

```mermaid
flowchart LR
  RM-P0[RM-P0 Current truth] --> RM-P1[RM-P1 Stabilization]
  RM-P1 --> RM-P2[RM-P2 Implementation]
  RM-P2 --> RM-P3[RM-P3 Validation]
  RM-P3 --> RM-P4[RM-P4 Readiness]
```

### 5.2 Module map

```mermaid
flowchart TB
  GOV[RM-GOV-001 Governance]
  ROOT[RM-ROOT-001 Root order]
  EVD[RM-EVD-001 Evidence]
  QA[RM-QA-001 QA]
  REL[RM-REL-001 Release gate]
  GOV --> ROOT
  GOV --> EVD
  ROOT --> QA
  EVD --> QA
  QA --> REL
```

### 5.3 Dependency DAG

```mermaid
flowchart LR
  RM-AUD-001[RM-AUD-001 Read-only audit] --> RM-DSN-001[RM-DSN-001 Design]
  RM-DSN-001 --> RM-BLD-001[RM-BLD-001 Build]
  RM-BLD-001 --> RM-UAT-001[RM-UAT-001 UAT]
  RM-UAT-001 --> RM-REL-001[RM-REL-001 Release gate]
```

### 5.4 Gate map

```mermaid
flowchart TB
  READ[Read-only work] --> RORCH_OK[RORCH/MORCH allowed]
  MUTATE[Source mutation] --> HUMAN_SRC[HUMAN explicit authorization]
  MOVE[Move/delete files] --> HUMAN_FILE[HUMAN explicit authorization]
  DEPLOY[Push/tag/freeze/deploy] --> HUMAN_DEPLOY[HUMAN explicit authorization]
```

---

## 6. Quality gates

A roadmap is acceptable only if:

```text
- current state is explicit;
- target state is clear;
- every module has a stable ID;
- diagrams are included and show IDs;
- dependencies are visible;
- gates and authorizations are explicit;
- blocked paths are visible;
- parallel work is shown;
- risks and assumptions are preserved;
- metrics/evidence exist;
- next DAG is actionable;
- review/update rules exist;
- uncertainty is not hidden;
- recommendation is separated from authorization;
- roadmap is distinguished from backlog, MR.0 and HO.1.
```

---

## 7. Anti-stub rule

Reject any roadmap that is only:

```text
- status rows;
- “synced” claims;
- headers;
- short current-state summary;
- task list without dependencies;
- calendar without gates;
- backlog without strategy;
- prose without diagrams;
- diagrams without module IDs;
- no next executable DAG.
```

Use:

```text
STATUS=REJECTED_AS_INCOMPLETE_ROADMAP
```

---

## 8. Acceptance checklist

```text
[ ] Version/timestamp exists.
[ ] One active roadmap is identified.
[ ] North Star exists.
[ ] Current State exists.
[ ] Target State exists.
[ ] Strategy exists.
[ ] Module Catalog exists.
[ ] All modules have IDs.
[ ] All WBS/task rows have IDs.
[ ] Phase / Timeline diagram exists.
[ ] Module Map exists.
[ ] Dependency DAG exists.
[ ] Gate / Authorization Map exists.
[ ] WBS or execution structure exists.
[ ] Specialist/complex tasks are identified when applicable.
[ ] Priorities exist.
[ ] Cleanup/order module exists when cleanup is in scope.
[ ] Gates/authorizations are explicit.
[ ] Do-not-do list exists.
[ ] Next DAG exists.
[ ] Roadmap vs backlog vs MR.0 vs HO.1 is distinguished.
```

If a required checkbox fails, do not deliver as final.

---

## 9. Failure modes to avoid

```text
FAIL-001 Roadmap as wish list.
FAIL-002 Roadmap as calendar without dependencies.
FAIL-003 Roadmap ignoring current evidence.
FAIL-004 Roadmap hiding authorization gates.
FAIL-005 Roadmap treating all tasks as equal.
FAIL-006 Roadmap unable to say “not ready.”
FAIL-007 Roadmap without review cadence.
FAIL-008 Roadmap confusing backlog with strategy.
FAIL-009 Roadmap without diagrams.
FAIL-010 Roadmap without module IDs.
FAIL-011 Diagrams that do not match module catalog.
FAIL-012 Roadmap omitting a major known user-requested workstream.
FAIL-013 Roadmap accepting a stub as complete.
FAIL-014 Roadmap creating parallel sources of truth.
```

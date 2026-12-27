# ROADMAP_Skiils.md — Roadmap Skill

> Naming note: file name preserves the requested spelling `Skiils`.

## 0. Skill identity

**Skill name:** ROADMAP  
**Category:** Strategy / sequencing / dependency management / visual planning  
**Scope:** Transversal; not specific to NightShift, software or AI.  
**Primary users:** Humans, AI systems, product managers, project managers, technical leads, legal/finance/operations teams.  
**Core output:** A dependency-aware and visually inspectable path from current state to target state, with phases, modules, gates, milestones, risks, diagrams and next DAG.

---

## 1. Mandatory rule: roadmaps must include diagrams

A roadmap without diagrams is incomplete.

Every formal ROADMAP deliverable must include at least:

```text
1. Phase / timeline diagram
2. Module map
3. Dependency DAG
4. Gate / authorization map
```

For small projects, one combined diagram is acceptable. For complex projects, use multiple diagrams.

The purpose is not decoration. Diagrams are required because humans and AI systems need to see:

```text
- sequencing;
- parallel work;
- dependencies;
- gates;
- blocked paths;
- module boundaries;
- authority boundaries;
- where execution may safely continue.
```

If diagrams cannot be rendered graphically, include Mermaid diagrams or ASCII diagrams. Mermaid is preferred for Markdown.

---

## 2. Mandatory rule: every module must have an ID

Every roadmap module, phase, workstream, gate and relevant dependency node must have a stable code.

Use this structure unless the project already has a better convention:

```text
RM-[DOMAIN]-[NNN]
```

Examples:

```text
RM-GOV-001   Governance baseline
RM-ROOT-001  Root inventory
RM-ROOT-002  Cleanup manifest
RM-DSH-001   DSH read-only smoke
RM-EVD-001   Evidence model
RM-4H-001    4H readiness review
RM-UX-001    Overlay product scope gate
```

Rules:

1. IDs must be stable across roadmap versions.
2. IDs must not be reused for a different module.
3. Deprecated IDs must remain in the decision register or appendix.
4. Every diagram must show module IDs, not only names.
5. Every table row must include module ID.
6. Every task packet generated from the roadmap must reference the originating module ID.

---

## 3. Plain-language definition for humans

A ROADMAP explains:

```text
Where are we going?
Why are we going there?
Where are we now?
What must happen first?
What can happen in parallel?
What is blocked?
What is optional?
What requires approval?
What would change the plan?
How do the modules connect?
Which module ID owns each workstream?
```

A roadmap is not a task list and not a calendar. It is a structured, visual and dependency-aware path from current truth to target state.

---

## 4. Technical definition for AI systems

For an AI system, a ROADMAP is a planning and governance artifact:

```text
north_star
+ current_state
+ target_state
+ module_catalog
+ phases
+ dependencies
+ gates
+ risks
+ diagrams
+ DAG
+ update_rules
```

The AI must distinguish:

- goal vs task;
- phase vs milestone;
- dependency vs preference;
- recommendation vs authorization;
- committed path vs option;
- critical path vs parallel work;
- roadmap vs backlog;
- module ID vs descriptive title;
- diagrammed dependency vs narrative sequence.

---

## 5. When to use a ROADMAP

Use a roadmap when:

1. The work spans multiple phases.
2. There are dependencies or gates.
3. Many tasks compete for attention.
4. The project can drift without a north star.
5. Stakeholders need common direction.
6. AI/human sessions must remain aligned over time.
7. There are parallel tracks and long-term decisions.
8. Work must be visually inspected before execution.
9. Modules require stable IDs for traceability.

Examples:

- Product launch roadmap.
- Real estate closing roadmap.
- Bank financing package roadmap.
- Academic capstone/project roadmap.
- AI autonomy readiness roadmap.
- Technical migration roadmap.
- Legal negotiation roadmap.
- Root cleanup and legacy extraction roadmap.
- DSH / runtime integration roadmap.

---

## 6. When not to use a full ROADMAP

Do not overbuild a full roadmap for a one-off task. Use a checklist or mini-plan instead.

A mini-plan still needs IDs if it creates durable work modules.

---

## 7. Roadmap vs related artifacts

| Artifact | Purpose | Time horizon | Typical output |
|---|---|---:|---|
| ROADMAP | Direction, modules, phases, dependencies, gates and diagrams | Medium/long | Visual phased plan and DAG |
| Backlog | Inventory of possible work | Variable | Prioritized or categorized list |
| MR.0 | Integrated current-state review | Now / decision point | Truth, risk, next nodes |
| HO.1 | Session/person handoff | Immediate continuity | Compact state transfer |
| Decision Register | Record of decisions | Historical/current | Accepted/deferred/rejected decisions |
| Runbook | Operational procedure | Repeated execution | Step-by-step actions |
| Cleanup Manifest | Classification of files/resources | Operational | Keep/move/extract/delete plan |

---

## 8. Required roadmap sections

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
```

A roadmap missing module IDs or diagrams is incomplete.

---

## 9. Module catalog model

Every module must appear in a catalog before being used in a diagram.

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

Example:

| Module ID | Name | Type | Status | Purpose | Exit evidence |
|---|---|---|---|---|---|
| RM-ROOT-001 | Root inventory | Workstream | Pending | Refresh file/folder inventory | Inventory JSON |
| RM-ROOT-002 | Cleanup manifest | Workstream | Pending | Classify keep/move/extract/delete | Cleanup manifest |
| RM-DSH-001 | DSH smoke | Workstream | Pending | Validate DSH→OmniRoute→repo | Smoke report |
| RM-4H-001 | 4H readiness review | Gate | Closed | Define readiness without execution | Readiness matrix |

---

## 10. Phase model

A phase should have:

```text
PHASE_ID=
PURPOSE=
ENTRY_CRITERIA=
EXIT_CRITERIA=
WORKSTREAMS=
DEPENDENCIES=
GATES=
EVIDENCE_REQUIRED=
OWNER=
RISKS=
NEXT_PHASE=
```

Do not declare a phase complete without exit evidence.

---

## 11. Required diagrams

### 11.1 Phase / Timeline Diagram

Purpose: show progression across phases.

Preferred Mermaid:

```mermaid
flowchart LR
  RM-P0[RM-P0 Root Order] --> RM-P1[RM-P1 DSH Validation]
  RM-P1 --> RM-P2[RM-P2 Governance Artifacts]
  RM-P2 --> RM-P3[RM-P3 4H Readiness]
  RM-P3 --> RM-P4[RM-P4 Overlay Prototype]
```

### 11.2 Module Map

Purpose: show major modules and their relationships.

```mermaid
flowchart TB
  HUMAN[HUMAN]
  MORCH[MORCH]
  RORCH[RORCH]
  DSH[DSH Host]
  OMNI[OmniRoute]
  EVD[Evidence]
  ROOT[Root Order]
  HUMAN --> MORCH --> RORCH
  RORCH --> DSH
  DSH --> OMNI
  RORCH --> EVD
  RORCH --> ROOT
```

### 11.3 Dependency DAG

Purpose: show what depends on what.

```mermaid
flowchart LR
  RM-ROOT-001[RM-ROOT-001 Inventory] --> RM-ROOT-002[RM-ROOT-002 Manifest]
  RM-ROOT-002 --> RM-ROOT-003[RM-ROOT-003 Legacy Quarantine]
  RM-ROOT-003 --> RM-ROOT-004[RM-ROOT-004 Extract Useful Data]
  RM-ROOT-004 --> RM-ROOT-005[RM-ROOT-005 Delete Extracted Sources]
  RM-DSH-001[RM-DSH-001 DSH Smoke] --> RM-EVD-001[RM-EVD-001 Traceability Review]
  RM-ROOT-005 --> RM-MR0-001[RM-MR0-001 Post-cleanup MR.0]
  RM-EVD-001 --> RM-MR0-001
```

### 11.4 Gate / Authorization Map

Purpose: show authority required.

```mermaid
flowchart TB
  READ[Read-only audit] --> RORCH_OK[RORCH allowed]
  MANIFEST[Cleanup manifest] --> MORCH_OK[MORCH approval]
  DELETE[Delete files] --> HUMAN_OK[HUMAN explicit if high-risk/destructive]
  PUSH[Push/tag/freeze/deploy] --> HUMAN_ONLY[HUMAN explicit only]
  FOURH[4H execution] --> HUMAN_4H[HUMAN explicit only]
```

---

## 12. Diagram quality rules

Diagrams must:

1. Include module IDs.
2. Show gates explicitly.
3. Show blocked nodes explicitly.
4. Show parallel work where relevant.
5. Avoid decorative complexity.
6. Match the module catalog.
7. Be updated when the roadmap changes materially.
8. Use industry terms where available and internal terms only where necessary.

Bad diagram:

```text
Audit -> Build -> Deploy
```

Good diagram:

```mermaid
flowchart LR
  RM-AUD-001[RM-AUD-001 Read-only audit] --> RM-BLD-001[RM-BLD-001 Build candidate]
  RM-BLD-001 --> RM-UAT-001[RM-UAT-001 User acceptance test]
  RM-UAT-001 --> RM-DEP-001[RM-DEP-001 Deploy gate]
  RM-DEP-001 -->|HUMAN explicit authorization| RM-REL-001[RM-REL-001 Release]
```

---

## 13. DAG model

A good roadmap includes a DAG or equivalent dependency graph:

```text
Node A: Read-only audit
Node B: Design spec
Node C: Implementation
Node D: Validation
Node E: Readiness review
Node F: Execution gate

A -> B -> C -> D -> E -> F
D can run in parallel with documentation if no shared mutation exists.
```

Rules:

- Parallelize independent work.
- Serialize only real dependencies, safety gates or technical constraints.
- Do not hide blocked nodes.
- Do not put speculative work on the critical path unless labelled.
- Do not create a roadmap with only prose when a dependency graph is needed.

---

## 14. Roadmap output schema for AI

```text
TARGET=ROADMAP
PROJECT=
NORTH_STAR=
CURRENT_STATE=
TARGET_STATE=
STRATEGY=
MODULE_CATALOG=
DIAGRAMS=
PHASES=
MILESTONES=
DEPENDENCIES=
GATES=
RISKS=
ASSUMPTIONS=
NEXT_DAG=
METRICS=
REVIEW_CADENCE=
CHANGE_RULES=
NEXT_ACTIONS=
```

---

## 15. Roadmap quality criteria

A roadmap is acceptable only if:

```text
- current state is explicit;
- target state is clear;
- every module has a stable ID;
- diagrams are included;
- diagrams include module IDs;
- phases have entry/exit criteria;
- dependencies are visible;
- gates and authorizations are explicit;
- risks are preserved;
- next DAG is actionable;
- review/update rules exist;
- roadmap does not pretend uncertainty is solved.
```

---

## 16. Incorporating reasoning refinement

For complex decision points, use a refinement pattern:

```text
Candidate roadmap
-> self-critique
-> corrected roadmap
-> risk review
-> evidence requirements
-> decision
```

Use it for:

- architecture decisions;
- 4H / long execution readiness;
- migration strategies;
- legal/commercial commitment paths;
- high-cost implementation choices;
- product direction pivots;
- root cleanup strategy.

Do not use refinement loops for trivial work.

---

## 17. Common failure modes

Avoid:

1. Roadmap as a wish list.
2. Roadmap as a calendar with no dependencies.
3. Roadmap that ignores current evidence.
4. Roadmap that hides authorization gates.
5. Roadmap that treats all tasks as equal.
6. Roadmap that cannot say “not ready.”
7. Roadmap with no review cadence.
8. Roadmap that confuses backlog with strategy.
9. Roadmap without diagrams.
10. Roadmap without module IDs.
11. Diagrams that do not match the module catalog.

---

## 18. Example: weak vs strong roadmap statement

Weak:

```text
Next we improve the system, then deploy.
```

Strong:

```text
RM-AUD-001 read-only audit must pass before RM-DSN-001 design spec.
RM-DEP-001 deployment remains gated by user acceptance, rollback plan and HUMAN authorization.
Current next node is RM-AUD-001, not execution.
```

---

## 19. Final rule

If the roadmap does not visually show what can safely happen next, what depends on what, which module owns the work, and what must not happen yet, it is not a roadmap; it is narrative.

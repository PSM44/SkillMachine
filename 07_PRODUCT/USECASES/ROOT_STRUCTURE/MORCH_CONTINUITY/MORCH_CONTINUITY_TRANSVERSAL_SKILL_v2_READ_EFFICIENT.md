# MORCH_CONTINUITY.md — Transversal Continuity Skill
## Same-Orchestrator Session Continuity / Bootstrap Protocol

**Skill name:** MORCH_CONTINUITY  
**Scope:** Transversal.  
**Purpose:** Enable a new session of the same Meta-Orchestrator role to continue a project in <=2 iterations using a canonical bootstrap source, without reconstructing history from chat, temporary files, Drive searches or memory.  
**Version:** 2026-10-08 v2 — read-efficiency edition.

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
- HUMAN selects next front or authorizes a specific task.
```

If more than 2 iterations are required only to recover context, the continuity system failed.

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
1. GitHub / canonical repository bootstrap.
2. Local repo bootstrap if GitHub is unavailable but local repo is visible.
3. BATON only if MORCH bootstrap is unavailable or the receiving AI is blank.
4. Drive/ZIP handoff only as fallback.
5. Chat transcript / long memory only as last resort.
```

Do not make `/mnt/data` or temporary attachments the canonical continuity source.

---

## 4. Required bootstrap files

A project using this skill should maintain:

```text
00_BOOTSTRAP/MORCH.json
00_BOOTSTRAP/MORCH.md
00_BOOTSTRAP/MORCH_MANIFEST.json
00_BOOTSTRAP/MORCH_START.md
```

Recommended optional index:

```text
00_BOOTSTRAP/MORCH_INDEX.json
```

Optional BATON:

```text
90_BATON/BATON_LATEST.md
90_BATON/BATON_LATEST.zip
```

---

## 5. Read layers

### Layer 0 — always read

Always read only:

```text
00_BOOTSTRAP/MORCH.json
00_BOOTSTRAP/MORCH.md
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
00_BOOTSTRAP/MORCH_MANIFEST.json
00_BOOTSTRAP/MORCH_INDEX.json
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
    "00_BOOTSTRAP/MORCH.json",
    "00_BOOTSTRAP/MORCH.md"
  ],
  "read_on_drift": [
    "00_BOOTSTRAP/MORCH_MANIFEST.json"
  ],
  "read_on_workstream_selection": [
    "01_HUMAN/<active_roadmap>.md"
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
- 00_BOOTSTRAP/MORCH.md
- 00_BOOTSTRAP/MORCH.json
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
- Expected head/branch observed or acceptable reported state is clear.
- Active roadmap path identified.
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
- Active roadmap unavailable.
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
- remote head not matching bootstrap manifest;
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
[ ] Active roadmap updated if materially changed.
[ ] BATON updated if blank-AI handoff changed.
[ ] Commit/push status recorded according to project policy.
[ ] New-session prompt tested conceptually.
```

If bootstrap is not updated:

```text
CONTINUITY_STATUS=LOCAL_OR_SESSION_ONLY
NEW_MORCH_EXPECTED_ITERATIONS=>2
```

If bootstrap is updated and visible in canonical source:

```text
CONTINUITY_STATUS=BOOTSTRAP_READY
NEW_MORCH_EXPECTED_ITERATIONS<=2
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

MORCH continuity is successful only if a new MORCH session can read the minimum canonical bootstrap, return PASS/PARTIAL/BLOCKED, identify next gates/fronts, and wait for HUMAN direction without rediscovering the project or reading unnecessary files.

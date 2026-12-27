# MORCH_CONTINUITY.md — Transversal Continuity Skill
## Same-Orchestrator Session Continuity / Bootstrap Protocol

**Skill name:** MORCH_CONTINUITY  
**Scope:** Transversal.  
**Purpose:** Enable a new session of the same Meta-Orchestrator role to continue a project in <=2 iterations using a canonical bootstrap source, without reconstructing history from chat, temporary files, Drive searches or memory.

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
- MORCH reads canonical bootstrap.
- MORCH returns PASS/PARTIAL/BLOCKED with current state and next gates.

Iteration 2:
- HUMAN selects next gate/front or authorizes a specific task.
```

If more than 2 iterations are required only to recover context, the continuity system failed.

---

## 2. Canonical bootstrap source hierarchy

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

## 3. Required bootstrap files

A project using this skill should maintain:

```text
00_BOOTSTRAP/MORCH.md
00_BOOTSTRAP/MORCH.json
00_BOOTSTRAP/MORCH_MANIFEST.json
00_BOOTSTRAP/MORCH_START.md
```

Optional but recommended:

```text
90_BATON/BATON_LATEST.md
90_BATON/BATON_LATEST.zip
```

---

## 4. MORCH.md requirements

`MORCH.md` is the concise human-readable continuity card.

Maximum target length: 150–250 lines unless the project is exceptionally complex.

Required sections:

```markdown
# MORCH Bootstrap

## 1. Project identity
## 2. Authority model
## 3. Canonical branch/head
## 4. Active roadmap
## 5. Active skills/rules
## 6. Current gates
## 7. NTV / active options
## 8. Prohibited actions
## 9. Next DAG
## 10. New session response schema
```

It must not contain full history, long discussion, or duplicated roadmap content.

---

## 5. MORCH.json requirements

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
- Do not include stale heads without marking them as stale/reported.
```

---

## 6. MORCH_MANIFEST.json requirements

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

## 7. MORCH_START.md requirements

`MORCH_START.md` gives the exact new-session protocol.

Must include:

```text
- what files to read first;
- what fields to return;
- max 2-iteration rule;
- fallback only if bootstrap missing;
- do-not-do list;
- distinction between MORCH continuity and BATON.
```

---

## 8. New MORCH response schema

A new MORCH session must respond with this schema first:

```text
BOOTSTRAP_STATUS=PASS|PARTIAL|BLOCKED
REMOTE_HEAD_OBSERVED=
ACTIVE_ROADMAP=
ACTIVE_SKILLS=
NTV_OPTIONS=
CURRENT_GATES=
NEXT_DAG=
BLOCKERS=
RECOMMENDED_NEXT_ACTION=
```

No long reconstruction unless `BOOTSTRAP_STATUS=BLOCKED`.

---

## 9. PASS / PARTIAL / BLOCKED criteria

### PASS

```text
- bootstrap files are readable;
- expected head/branch observed or acceptable reported state is clear;
- active roadmap identified;
- active skills identified;
- gates identified;
- next DAG identified;
- no blocker prevents user from choosing next action.
```

### PARTIAL

```text
- bootstrap readable but metadata drift exists;
- some active files missing or stale;
- remote/local discrepancy exists but continuity can proceed safely;
- next action is limited to repair/reconciliation.
```

### BLOCKED

```text
- bootstrap unavailable;
- core state cannot be read;
- active roadmap unavailable;
- gates unknown;
- repository source cannot be trusted;
- action would require guessing.
```

---

## 10. Metadata drift rule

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

## 11. NTV rule

Continuity must preserve non-tunnel vision.

New session must not collapse work into one path unless HUMAN explicitly chooses that path.

Keep available fronts visible:

```text
A. Cleanup / order
B. Documentation / roadmap
C. Skills / rules
D. Product / UX
E. Evidence / traceability
F. Runtime / backend
G. QA / operations
H. Project-specific additional paths
```

---

## 12. Authorization rule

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

## 13. Session closeout rule

Before ending a productive MORCH/RORCH session, update bootstrap when material state changed.

Closeout checklist:

```text
[ ] MORCH.md updated if state/gates/next DAG changed.
[ ] MORCH.json updated.
[ ] MORCH_MANIFEST.json updated.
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

## 14. Failure modes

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
```

---

## 15. Final rule

MORCH continuity is successful only if a new MORCH session can read the canonical bootstrap, return PASS/PARTIAL/BLOCKED, identify next gates/fronts, and wait for HUMAN direction without rediscovering the project from scratch.

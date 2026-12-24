# Final Review and Finish

Part of superripple:subagent-driven-development. Every task in the plan is
complete.

Work through these in order.

### 1. Full suite against the baseline

Run the same build, lint and test commands the baseline used. A failing test
that is not in the ledger's `Baseline failing` line is yours: fix it before
going on. Ledger `Final: suite <pass>/<total> · build <result> (baseline
<pass>/<total>)`.

**The system has a UI:** walk every main workflow of the design's section 4.1
from start to end in a browser, against the built app, with
superripple:webapp-testing (superripple:frontend-design says how to open it).
Check what the user sees, and that the console has no errors. A break is yours:
fix it before going on. Ledger `Final: e2e <pass>/<workflows>`. No browser →
ledger `Final: e2e ยังไม่ยืนยัน: <reason>`.

### 2. Security check

Use superripple:security-audit in diff review mode on the whole branch (merge
base to HEAD) and save the report to `docs/security/<topic>-security.md`.
Findings the gate blocks on are fixed now, by one implementer with TDD, and
the check runs again. `incomplete` is not a pass: follow "When the diff review
is incomplete" in that skill first. The rest join the fix wave and the handoff. Ledger
`Final: security <verdict> → <report path>`.

### 3. Code review

The final whole-branch review gets a package: run
`bash scripts/review-package PLAN_FILE MERGE_BASE HEAD` by its absolute path,
from the working tree you're executing in (MERGE_BASE = the commit the
branch started from, e.g. `git merge-base main HEAD`), so the reviewers read
one file instead of re-deriving the branch diff with git commands. Then use
superripple:branch-review with the package path, the plan, the design doc, and
`docs/design/UI/` when the branch touches UI. Its reviewers run on the most
capable available model (see SKILL.md's Model Selection). Give them the plan's
Review Focus section ("จุดที่ต้องรีวิว") and the ledger's `Ruling:`,
deferred-minor and parked lines so they can triage which must be fixed before
merge. Every line of their "Declined to judge" lists is yours to rule on and
ledger.

### 4. One fix wave

If the final whole-branch review returns findings, dispatch ONE fix subagent
with the complete findings list — not one fixer per finding.
Per-finding fixers each rebuild context and re-run suites; a real
session's final-review fix wave cost more than all its tasks combined.
Then run exactly one scoped re-review of the fix wave
(`bash scripts/review-package PLAN_FILE FIX_BASE HEAD` by its absolute path,
from the working tree you're executing in, over the fix range,
[re-review-prompt.md](../re-review-prompt.md)).
Adjudicate any residual findings as in the fix loop's breaker
(references/fix-loop.md): park with rulings, or rule on the load-bearing
ones and ledger what you decided. Only the four things that stop a running
plan (top of SKILL.md) stop you here. There is no second fix wave —
residual load-bearing findings surface to your human partner when
finishing-a-development-branch presents the options.

If a fix touches outside input, permissions or sensitive data, run the
security diff review again over the fix range.

### 5. Finish

Before you delete anything, collect every ledger line containing `Ruling:` —
preflight rulings, parked findings, breaker adjudications, all of them — into
your final message under "Rulings I made", in the order you made them, each
with what it costs if wrong. The list is exhaustive: if the ledger holds a
ruling, the list holds it. That list is the only place the decisions you
took on your human partner's behalf reach them — they read it and rework
whatever you got wrong. A ruling that dies with the workspace was a decision
made in secret.

When the final whole-branch review is clean and its fixes are merged, write
and commit the summary `docs/handoff/<topic>-summary.md` with
superripple:handoff. Do it before the next step: the baseline, rulings and
minors it reports live in the ledger. Then
delete this plan's workspace (`rm -rf <workspace>`) — the git history is
the record now. Sibling directories belong to other plans; leave them
alone.

Use superripple:finishing-a-development-branch.

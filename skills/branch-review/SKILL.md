---
name: branch-review
description: "Use when reviewing a branch, a PR, work-in-progress changes, or \"review since X\"; required after implementation and the security check, before the final handoff and before merge. ใช้เมื่อขอรีวิวโค้ด หรือเมื่อทำทุกงานในแผนเสร็จก่อนปิดงาน keyword: review, code review, ตรวจโค้ด, before merge"
---

Two-axis review of the changes since a fixed point:

- **Standards**: does the code conform to this repo's documented coding standards?
- **Requirements**: does the code faithfully implement the design doc, and does it hold up for the people who will use it?

Both axes run as **parallel sub-agents** so they don't pollute each other's context, then this skill aggregates their findings. Start every sub-agent with a fresh context window, on the most capable model available, named explicitly: an omitted model silently inherits the session's.

No sub-agent tool? Run the two axes yourself, one after the other, and put `⚠️ self-review (no sub-agent tool)` on the first line of the report: an author's review of their own code is weaker, and the reader has to know.

## Process

### 1. Pin the fixed point

- **Called from `executing-plans` or `subagent-driven-development`:** the fixed point is the commit the branch started from (`git merge-base <base-branch> HEAD`), and the review package file they generated is the diff. Pass its path to both sub-agents.
- **Called by the user:** whatever the user said is the fixed point (a commit SHA, branch name, tag, `main`, `HEAD~5`, etc.). If they didn't specify one, ask for it.

Without a package, the diff is `git diff --merge-base <fixed-point>` plus the untracked files (`git ls-files --others --exclude-standard`). List the commits with `git log <fixed-point>..HEAD --oneline`.

Before going further, confirm the fixed point resolves (`git rev-parse <fixed-point>`) and the diff is non-empty. A bad ref or empty diff should fail here, not inside two parallel sub-agents.

### 2. Identify the requirements source

Look for it in this order:

1. A path the caller passed (the plan, and the design doc on the plan's `**Design:**` line).
2. `docs/design/<topic>-design.md` matching the branch name or feature: section 0 holds the requirements. The plan is `docs/plan/<topic>-plan.md`. UI work also has `docs/design/UI/<screen>/`.
3. Issue references in the commit messages (`#123`, `Closes #45`), fetched with the forge's CLI.
4. If nothing is found, ask the user where it is. If they say there isn't one, the **Requirements** sub-agent reviews only part (d) of its brief and reports "no design doc available".

### 3. Identify the standards sources

Search the repo for every file that documents how code should be written: `CLAUDE.md`, `AGENTS.md`, `CODING_STANDARDS.md`, `CONTRIBUTING.md`, `docs/adr/`. When one of these exists, it must be on the list. Add `stack-rules.md` from the `using-superripple` skill (`../using-superripple/references/stack-rules.md`, as an absolute path): its table names the rule files for Rust, React, shadcn/ui, SQL and API code. Put the rule files that match the diff on the list too.

On top of whatever the repo documents, the Standards axis always carries the **smell baseline** below: a fixed set of Fowler code smells (_Refactoring_, ch.3) that applies even when a repo documents nothing. Two rules bind it:

- **The repo overrides.** A documented repo standard always wins; where it endorses something the baseline would flag, suppress the smell.
- **Always a judgement call.** Each smell is a labelled heuristic ("possible Feature Envy"), never a hard violation. Like any standard here, skip anything tooling already enforces.

Each smell reads *what it is* → *how to fix*; match it against the diff:

- **Mysterious Name**: a function, variable, or type whose name doesn't reveal what it does or holds. → rename it; if no honest name comes, the design's murky.
- **Duplicated Code**: the same logic shape appears in more than one hunk or file in the change. → extract the shared shape, call it from both.
- **Feature Envy**: a method that reaches into another object's data more than its own. → move the method onto the data it envies.
- **Data Clumps**: the same few fields or params keep travelling together (a type wanting to be born). → bundle them into one type, pass that.
- **Primitive Obsession**: a primitive or string standing in for a domain concept that deserves its own type. → give the concept its own small type.
- **Repeated Switches**: the same `switch`/`if`-cascade on the same type recurs across the change. → replace with polymorphism, or one map both sites share.
- **Shotgun Surgery**: one logical change forces scattered edits across many files in the diff. → gather what changes together into one module.
- **Divergent Change**: one file or module is edited for several unrelated reasons. → split so each module changes for one reason.
- **Speculative Generality**: abstraction, parameters, or hooks added for needs the design doesn't have. → delete it; inline back until a real need shows.
- **Message Chains**: long `a.b().c().d()` navigation the caller shouldn't depend on. → hide the walk behind one method on the first object.
- **Middle Man**: a class or function that mostly just delegates onward. → cut it, call the real target direct.
- **Refused Bequest**: a subclass or implementer that ignores or overrides most of what it inherits. → drop the inheritance, use composition.

### 4. Spawn both sub-agents in parallel

Issue both sub-agent calls together, in the foreground, and aggregate the reports they return.

Paste these **shared rules** into both prompts:

> - Read-only: do not change the working tree, the index, HEAD, or any branch.
> - Do the whole review yourself. Never spawn a sub-agent.
> - Every finding gives file:line, what is wrong, why it matters, how to fix it, and a severity: **Critical** (bug, security hole, data loss, broken feature), **Important** (missing requirement, fragile behaviour, damage you would block a merge over), **Minor** (everything else). Grade by the effect on the person using the software, not by whether the design mentions the trigger.
> - End with `Declined to judge`: every behaviour you considered and set aside, one line each with the reason. Empty means you set nothing aside.

**Standards sub-agent prompt** should include:

- The package path (or both diff commands) and the commit list.
- The list of standards-source files you found in step 3, **plus the smell baseline from step 3** pasted in full (the sub-agent has no other access to it).
- The brief: "Report, per file/hunk where relevant, (a) every place the diff violates a documented standard: cite the standard (file + the rule); and (b) any baseline smell you spot: name it and quote the hunk. Distinguish hard violations from judgement calls: documented-standard breaches can be hard, but baseline smells are always judgement calls (Minor, unless it is verbatim duplication of a logic block: Important), and a documented repo standard overrides the baseline. Skip anything tooling enforces."

**Requirements sub-agent prompt** should include:

- The package path (or both diff commands) and the commit list.
- The paths of the design doc, the plan, and `docs/design/UI/<screen>/` when the diff touches UI.
- The plan's `จุดที่ต้องรีวิว` (Review Focus) section verbatim, and the ledger's `Ruling:`, parked and deferred-minor lines, when the caller has them.
- The brief: "Report: (a) requirements the design doc asked for that are missing or partial; (b) behaviour in the diff that wasn't asked for (scope creep); (c) requirements that look implemented but where the implementation looks wrong; (d) defects the design doc is silent on but a reasonable person using this software would hit: unhandled errors and edge cases, broken callers, unsafe migrations, tests that assert nothing or only test mocks. A design's silence is not permission. For UI, compare against the approved design and check that logic inside the UI has tests. Quote the design line for each finding of (a) to (c)."

If there is no requirements source, say so in the final report.

### 5. Aggregate

Present the two reports under `## Standards` and `## Requirements` headings, verbatim or lightly cleaned. Do **not** merge or rerank findings across axes, because the two axes are deliberately separate (see _Why two axes_).

End with a summary: Critical / Important / Minor counts per axis, the worst issue _within each axis_ (if any), and `Ready to merge: Yes | With fixes | No`. Any open Critical or Important finding means it is not `Yes`.

What happens next belongs to the caller: `executing-plans` and `subagent-driven-development` run their one fix pass over Critical and Important. When the user asked for the review, give them the report and handle their decisions with `superripple:receiving-code-review`.

## Why two axes

A change can pass one axis and fail the other:

- Code that follows every standard but implements the wrong thing → **Standards pass, Requirements fail.**
- Code that does exactly what the design asked but breaks the project's conventions → **Requirements pass, Standards fail.**

Reporting them separately stops one axis from masking the other.

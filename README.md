# superripple

A skills library for Claude Code, forked from [superpowers](https://github.com/obra/superpowers) by Jesse Vincent. The skills are translated into Thai and the workflow is:

brainstorm → grill → design → design review (`scrutinize`) → plan → baseline tests → implement → tests + security check → code review → handoff

There is no separate spec document: requirements are section 0 of the design doc. TDD applies to logic, including logic inside UI. Pure presentation is checked with a passing build and a comparison with the approved design instead.

## Documents in your project

| Folder | Holds |
|---|---|
| `docs/design/` | Design docs, and screens in `docs/design/UI/` (Google Stitch exports go here) |
| `docs/plan/` | Implementation plans |
| `docs/handoff/` | One handoff per task, plus a summary per plan |
| `docs/security/` | Security reports |
| `docs/postmortem/` | Bug post-mortems |
| `docs/adr/`, `docs/GLOSSARY.md` | Decisions and project vocabulary |

## Skills by origin

| Origin | Skills |
|---|---|
| Written for superripple | `design`, `system-design`, `backend-design`, `frontend-design`, `managing-docs`, `handoff`, `test-baseline` |
| [shadcn-ui/ui](https://github.com/shadcn-ui/ui/tree/main/skills/shadcn) (official, MIT), unchanged, commit `3f0c4ac` | `shadcn` |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) (Apache 2.0) | `impeccable` |
| [mattpocock/skills](https://github.com/mattpocock/skills) (MIT), commit `688f28b`, adapted to the folders and steps above | `grill-with-docs`, `grilling`, `domain-modeling`, `code-review`, `codebase-design` |
| [thananon/9arm-skills](https://github.com/thananon/9arm-skills) (no license published), unchanged, commit `a1fc303` | `debug-mantra`, `scrutinize`, `post-mortem`, `qwenchance` |
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) (MIT), plus one section on where reports go | `security-audit` |
| superpowers (MIT) | the rest |

## Install

```
/plugin marketplace add devf51/superripple
/plugin install superripple@superripple-dev
```

**If you also have the original superpowers plugin, disable it first.** Both plugins use the same skill names (brainstorming, writing-plans, …) and store files in different places, so running both mixes the two workflows:

```
claude plugin disable superpowers@superpowers-marketplace
```

## Notes

- `impeccable` downloads its engine binary from the impeccable GitHub releases on first use and checks it against the SHA-256 sums in `skills/impeccable/scripts/engine-checksums.txt`.
- `shadcn` runs `npx shadcn@latest`, so it needs Node.js and access to the npm registry.
- Plans may use either `### Task N:` or `### งานที่ N:` headings; the plan scripts accept both. Self-check: `tests/task-brief.sh`. Links between skills: `tests/skill-refs.sh`.

## License

MIT, see [LICENSE](LICENSE). Skills from other projects keep the license file in their own folder. The four skills from thananon/9arm-skills are copied unchanged; that repository publishes no license.

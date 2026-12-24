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
| `docs/adr/`, `docs/GLOSSARY.md` | One ADR per architecture decision with an index, and project vocabulary |

## Skills by origin

| Origin | Skills |
|---|---|
| Written for superripple | `design`, `system-design`, `backend-design`, `frontend-design`, `managing-docs`, `handoff`, `test-baseline` |
| [shadcn-ui/ui](https://github.com/shadcn-ui/ui/tree/main/skills/shadcn) (official, MIT), unchanged, commit `3f0c4ac` | `shadcn` |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) (Apache 2.0) | `impeccable` |
| [mattpocock/skills](https://github.com/mattpocock/skills) (MIT), commit `688f28b`, adapted to the folders and steps above | `grill-with-docs`, `grilling`, `domain-modeling`, `branch-review` (upstream name `code-review`, renamed because Claude Code has a built-in skill with that name), `codebase-design` |
| [thananon/9arm-skills](https://github.com/thananon/9arm-skills) (no license published), unchanged, commit `a1fc303` | `debug-mantra`, `scrutinize`, `post-mortem`, `qwenchance` |
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) (MIT), plus one section on where reports go | `security-audit` |
| [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) (MIT), commit `18e8440`; the first one is renamed from `vercel-react-best-practices` | `react-best-practices`, `web-design-guidelines` |
| [leonardomso/rust-skills](https://github.com/leonardomso/rust-skills) (MIT), unchanged, commit `0e94a9e`, with all 268 files of `rules/` | `rust-skills` |
| [supabase/agent-skills](https://github.com/supabase/agent-skills) (MIT), unchanged, commit `c9be0e9` | `supabase-postgres-best-practices` |
| [anthropics/skills](https://github.com/anthropics/skills) (Apache 2.0), commit `719bc4d`; `scripts/with_server.py` is the version from [PR #1039](https://github.com/anthropics/skills/pull/1039) (`c05ad27`, not merged upstream), which fixes a shell injection | `webapp-testing` |
| [wshobson/agents](https://github.com/wshobson/agents) (MIT), unchanged, commit `dcc9d91` | `api-design-principles`, `postgresql-table-design`, `architecture-patterns`, `architecture-decision-records` |
| superpowers (MIT) | the rest |

Where our rules differ from an unchanged skill (money, JSON names, clippy, tests against a real database), the rule is in `skills/using-superripple/references/stack-rules.md` and the skills it points to.

## ติดตั้ง (Install)

รันในโฟลเดอร์โปรเจกต์ คำสั่งเดียว ดึงจาก GitHub โดยตรง ต้องมี Node.js:

```
npx skills add devf51/superripple
```

ตัวติดตั้งจะถามว่าเอา skill ไหน ให้ AI ตัวไหน และลงที่โปรเจกต์หรือทั้งเครื่อง **ให้เลือกทุก skill** เพราะแต่ละตัวเรียกกันต่อ ถ้าไม่อยากตอบคำถาม:

```
npx skills add devf51/superripple --skill '*' --agent claude-code --yes
```

| อยากทำ | คำสั่ง |
|---|---|
| ลงทั้งเครื่อง ใช้ได้ทุกโปรเจกต์ | เพิ่ม `--global` |
| อัปเดตเป็นรุ่นล่าสุด | `npx skills update` |
| ดูรายชื่อก่อนลง | `npx skills add devf51/superripple --list` |
| ลงจาก branch อื่น | `npx skills add devf51/superripple#<branch>` |

`npx skills` ลงเฉพาะ skill ไม่ลง hook ที่สั่งให้อ่าน `using-superripple` ทุกครั้งที่เริ่มเซสชัน เพื่อให้แน่ใจว่า AI เริ่มจาก skill นั้นเสมอ เพิ่มบรรทัดนี้ใน `CLAUDE.md` (หรือ `AGENTS.md`) ของโปรเจกต์:

```
เริ่มทุกบทสนทนาด้วยการเรียก skill `using-superripple` ก่อนตอบหรือลงมือทำอะไร
```

### อีกทาง: ลงเป็นปลั๊กอินของ Claude Code

ได้ hook มาด้วย ไม่ต้องเพิ่มบรรทัดข้างบน:

```
/plugin marketplace add devf51/superripple
/plugin install superripple@superripple-dev
```

**เลือกทางเดียว** ลงทั้งสองทางจะมี skill ซ้ำกันสองชุด และถ้ามีปลั๊กอิน superpowers ตัวเดิมอยู่ ให้ปิดก่อน เพราะชื่อ skill ซ้ำกันและเก็บไฟล์คนละที่:

```
claude plugin disable superpowers@superpowers-marketplace
```

## Notes

- `impeccable` downloads its engine binary from the impeccable GitHub releases on first use and checks it against the SHA-256 sums in `skills/impeccable/scripts/engine-checksums.txt`.
- `webapp-testing` needs Playwright installed in the project first; `frontend-design` says how.
- `shadcn` runs `npx shadcn@latest`, so it needs Node.js and access to the npm registry.
- Plans may use either `### Task N:` or `### งานที่ N:` headings; the plan scripts accept both. Self-check: `tests/task-brief.sh`. Links between skills: `tests/skill-refs.sh`.

## License

MIT, see [LICENSE](LICENSE). Skills from other projects keep the license file in their own folder. The four skills from thananon/9arm-skills are copied unchanged; that repository publishes no license.

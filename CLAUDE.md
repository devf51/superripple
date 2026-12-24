# superripple

ปลั๊กอิน skills สำหรับ Claude Code (fork จาก superpowers แปลเป็นไทย เพิ่มขั้น grill, design, baseline, security และ handoff) ไม่มีโค้ดแอป: เนื้อหาหลักคือ `skills/*/SKILL.md`

## โครงสร้าง
- `skills/<ชื่อ>/SKILL.md` — skill แต่ละตัว (frontmatter `name`, `description`) ไฟล์อ้างอิงอยู่ในโฟลเดอร์เดียวกัน
- `hooks/session-start` — ฉีด `skills/using-superripple/SKILL.md` เข้าบริบททุกเซสชัน
- `.claude-plugin/`, `.version-bump.json`, `scripts/bump-version.sh` — metadata และการขึ้นเวอร์ชัน (ห้ามแก้เลขเวอร์ชันมือ ใช้สคริปต์)
- `tests/task-brief.sh` — self-check ของสคริปต์แผน; `tests/skill-refs.sh` — ตรวจ frontmatter ลิงก์ระหว่าง skill และไฟล์ใน `rules/`, `references/` ที่ SKILL.md ลิงก์ถึง; `scripts/lint-shell.sh` — lint shell
- `docs/` — เอกสารของ repo นี้ (ปัจจุบันมี `docs/windows/`)

## ลำดับงานของ workflow
brainstorming → grill-with-docs → design (system-design, frontend-design, backend-design) → scrutinize → writing-plans → test-baseline → subagent-driven-development หรือ executing-plans → เทสต์ (รวม e2e ถ้ามีหน้าจอ) + security-audit → branch-review → handoff → finishing-a-development-branch

- ไม่มีขั้นหรือไฟล์ spec: requirement คือหัวข้อ 0 ของ `docs/design/<topic>-design.md`
- ที่อยู่ของเอกสารทุกชนิดอยู่ในตารางของ `managing-docs` ที่เดียว แก้ path ที่นั่นก่อน แล้ว grep แก้ที่อื่นให้ตรง
- เทมเพลตและกฎของ handoff อยู่ใน `handoff` ที่เดียว

## กฎการแก้ไข
- เนื้อหา skill เขียนเป็นภาษาไทย ชื่อ skill, path, คำสั่ง และ keyword ในโค้ดคงเป็นอังกฤษ
- หัวงานในแผนใช้ได้ทั้ง `### Task N:` และ `### งานที่ N:` สคริปต์ต้องรองรับทั้งคู่
- เมื่อแก้ skill ให้ใช้ `superripple:writing-skills` และ grep หาข้อความที่อ้างถึงกฎเดิมในทุก skill ก่อนจบ (กฎเดียวกันมักซ้ำใน `executing-plans` และ `subagent-driven-development`)
- แก้ ลบ หรือเปลี่ยนชื่อ skill → รัน `tests/skill-refs.sh`
- แก้ `hooks/` หรือสคริปต์ → รัน `scripts/lint-shell.sh` และ `tests/task-brief.sh`
- skill จากที่อื่นมีไฟล์ LICENSE ในโฟลเดอร์ตัวเอง (impeccable, security-audit, shadcn, codebase-design, grill-with-docs, grilling, domain-modeling, branch-review (ต้นทางชื่อ code-review), react-best-practices, web-design-guidelines, rust-skills, supabase-postgres-best-practices, webapp-testing, api-design-principles, postgresql-table-design, architecture-patterns, architecture-decision-records) ห้ามลบ ที่มาและ commit อยู่ใน README
- `debug-mantra`, `scrutinize`, `post-mortem`, `qwenchance` คัดลอกตรงตัวจาก thananon/9arm-skills (ไม่มี license) และ `shadcn` คัดลอกตรงตัวจาก shadcn-ui/ui ห้ามแปลหรือแก้เนื้อหา ถ้าต้องปรับพฤติกรรมให้เขียนใน `using-superripple` หรือ skill ที่เรียกมัน
- ชุดที่คัดลอกจาก vercel-labs, leonardomso, supabase, anthropics และ wshobson ก็ห้ามแก้เนื้อหา กฎเฉพาะของเราอยู่ใน `system-design`, `backend-design`, `frontend-design` และ `using-superripple` ที่ต่างจากต้นทางมีสองจุด sync แล้วต้องทำซ้ำ: `name` ของ `react-best-practices` (ต้นทางชื่อ `vercel-react-best-practices`) และ `webapp-testing/scripts/with_server.py` ที่มาจาก PR #1039 (ห้ามกลับไปใช้ `shell=True`)
- กฎตามเทคโนโลยีที่ subagent และผู้รีวิวต้องรู้ และกฎที่ต่างจาก skill ต้นทาง (เงิน ชื่อใน JSON serde clippy) อยู่ใน `skills/using-superripple/references/stack-rules.md` ที่เดียว รายละเอียด API/ฐานข้อมูลอยู่ใน `backend-design`
- เกณฑ์ "งานเล็ก" (ไฟล์เดียว ไม่แตะโลจิก, API หรือฐานข้อมูล) อยู่ทั้งใน `using-superripple` และ `brainstorming` แก้ต้องแก้คู่กัน
- `rust-skills/rules/` ต้องมีครบ ไม่อย่างนั้น skill จะสั่งให้ไปดึงกฎจาก GitHub
- repo ต้องติดตั้งด้วย `npx skills add devf51/superripple` ได้: ทุก skill อยู่ที่ `skills/<ชื่อ>/SKILL.md` ใช้ได้โดยไม่พึ่ง hook หรือไฟล์นอก `skills/` ตรวจด้วย `npx skills add . --list`
- ทางติดตั้งหลักใน README คือปลั๊กอิน `claude plugin update` ดึงของใหม่เฉพาะเมื่อเลขเวอร์ชันเปลี่ยน ก่อนรวมงานเข้า `main` ต้องรัน `scripts/bump-version.sh <เวอร์ชันใหม่>`
- `security-audit` มีหัวข้อ "In a superripple project" (รวมหัวข้อย่อย "When the diff review is incomplete") ที่เราเพิ่มเอง sync จากต้นทางแล้วต้องใส่กลับ

## กฎที่ปลั๊กอินบังคับกับ AI (อย่าทำให้อ่อนลงโดยไม่ถามผู้ใช้)
- เริ่มเซสชันต้องอ่าน `docs/` ของโปรเจกต์ก่อนลงมือ: รายชื่อไฟล์, สารบัญ ADR, `-wip` ทุกไฟล์, summary ล่าสุด, GLOSSARY แล้วเอกสารทุกฉบับของเรื่องที่จะทำ (`using-superripple`)
- commit แผนก่อนสร้าง worktree และรัน baseline ใน worktree
- ระหว่างทำตามแผน คำสั่ง "หยุดถามผู้ใช้" ใน skill อื่นไม่ใช่เหตุให้หยุด
- ทุกงานในแผนมี "เสร็จเมื่อ" (จุดที่เสร็จ + หลักฐาน) และห้ามบันทึกว่าเสร็จถ้าไม่มีหลักฐาน
- handoff รายงานเขียนเฉพาะงานที่มีเนื้องานชัดเจน; แก้เล็กต่อจากงานเดิม → เพิ่มในไฟล์เดิม, แก้ใหญ่ → ไฟล์ใหม่; สรุปท้ายเขียนทุกครั้งที่จบแผน
- โลจิกทุกที่ รวมใน UI ใช้ TDD; หน้าตาที่ทำตามแบบไม่ต้องเขียนเทสต์ แต่ต้อง build ผ่านและเทียบกับแบบก่อนบอกว่าเสร็จ
- ทุกการตัดสินใจเรื่องสถาปัตยกรรมมี ADR (`system-design` เป็นเจ้าของกฎ)
- โค้ด Rust ใช้ `rust-skills` และรัน `cargo clippy` ทุกครั้ง: exit 0 หรือไม่มีคำเตือนใหม่ถ้าโปรเจกต์มีอยู่ก่อน
- หน้าจอทุกหน้าตรวจด้วย `web-design-guidelines` หลัง `/impeccable polish`
- เรียก skill เมื่อมีโอกาสเกี่ยวข้องแม้ 1%

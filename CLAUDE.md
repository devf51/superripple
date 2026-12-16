# superripple

ปลั๊กอิน skills สำหรับ Claude Code (fork จาก superpowers แปลเป็นไทย เพิ่มขั้น design) ไม่มีโค้ดแอป: เนื้อหาหลักคือ `skills/*/SKILL.md`

## โครงสร้าง
- `skills/<ชื่อ>/SKILL.md` — skill แต่ละตัว (frontmatter `name`, `description`) ไฟล์อ้างอิงอยู่ในโฟลเดอร์เดียวกัน
- `hooks/session-start` — ฉีด `skills/using-superripple/SKILL.md` เข้าบริบททุกเซสชัน
- `.claude-plugin/`, `.version-bump.json`, `scripts/bump-version.sh` — metadata และการขึ้นเวอร์ชัน (ห้ามแก้เลขเวอร์ชันมือ ใช้สคริปต์)
- `tests/task-brief.sh` — self-check ของสคริปต์แผน; `scripts/lint-shell.sh` — lint shell
- `docs/` — เอกสารของ repo นี้ (ปัจจุบันมี `docs/windows/`)

## ลำดับงานของ workflow
brainstorming (spec) → design → writing-plans → subagent-driven-development หรือ executing-plans → finishing-a-development-branch

## กฎการแก้ไข
- เนื้อหา skill เขียนเป็นภาษาไทย ชื่อ skill, path, คำสั่ง และ keyword ในโค้ดคงเป็นอังกฤษ
- หัวงานในแผนใช้ได้ทั้ง `### Task N:` และ `### งานที่ N:` สคริปต์ต้องรองรับทั้งคู่
- เมื่อแก้ skill ให้ใช้ `superripple:writing-skills` และ grep หาข้อความที่อ้างถึงกฎเดิมในทุก skill ก่อนจบ (กฎเดียวกันมักซ้ำใน `executing-plans` และ `subagent-driven-development`)
- แก้ `hooks/` หรือสคริปต์ → รัน `scripts/lint-shell.sh` และ `tests/task-brief.sh`
- `skills/impeccable` (Apache 2.0) และ `skills/security-audit` (MIT) มีลิขสิทธิ์ของตัวเอง ห้ามลบไฟล์ license
- `skills/debug-mantra` คัดลอกตรงตัวจาก thananon/9arm-skills (ไม่มี license) ห้ามแปลหรือแก้เนื้อหา

## กฎที่ปลั๊กอินบังคับกับ AI (อย่าทำให้อ่อนลงโดยไม่ถามผู้ใช้)
- เริ่มเซสชันต้องอ่าน `docs/` ของโปรเจกต์ก่อนลงมือ (`using-superripple`)
- ทุกงานในแผนมี "เสร็จเมื่อ" (จุดที่เสร็จ + หลักฐาน) และห้ามบันทึกว่าเสร็จถ้าไม่มีหลักฐาน
- handoff เขียนเฉพาะงานที่มีเนื้องานชัดเจน; แก้เล็กต่อจากงานเดิม → เพิ่มในไฟล์เดิม, แก้ใหญ่ → ไฟล์ใหม่

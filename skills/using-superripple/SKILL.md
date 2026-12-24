---
name: using-superripple
description: "ใช้เมื่อเริ่มบทสนทนาใดๆ (Use when starting any conversation): กำหนดวิธีค้นหาและเรียก skill ต้องเรียก skill ที่เกี่ยวข้องก่อนตอบหรือถามคำถามทุกครั้ง แม้โอกาสที่เกี่ยวข้องเพียง 1%"
---

<SUBAGENT-STOP>
ถ้าคุณถูกส่งมาเป็น subagent เพื่อทำงานเฉพาะอย่าง ให้ข้าม skill นี้
</SUBAGENT-STOP>

<EXTREMELY-IMPORTANT>
ถ้าคิดว่ามีโอกาสแม้ 1% ที่ skill ใดจะเกี่ยวข้องกับสิ่งที่กำลังทำ คุณต้องเรียก skill นั้นโดยไม่มีข้อยกเว้น

ถ้ามี skill ที่ตรงกับงาน คุณไม่มีทางเลือก ต้องใช้

เรื่องนี้ต่อรองไม่ได้ และห้ามหาเหตุผลมาเลี่ยง
</EXTREMELY-IMPORTANT>

## กฎ

**เรียก skill ที่เกี่ยวข้องหรือที่ถูกขอ "ก่อน" ตอบหรือลงมือทำอะไร** รวมถึงก่อนถามคำถามเพื่อขอความชัดเจน ก่อนสำรวจโค้ด หรือก่อนเปิดไฟล์ ถ้าเรียกแล้วพบว่าไม่เหมาะกับสถานการณ์ ก็ไม่ต้องใช้ต่อ

**เมื่อเริ่มเซสชัน ต้องอ่านโฟลเดอร์ `docs/` ของโปรเจกต์ก่อนลงมือ** เพื่อรู้ว่างานก่อนหน้าทำอะไรไปและอะไรค้าง:

1. รายชื่อไฟล์ทั้งหมดใน `docs/` และสารบัญ `docs/adr/README.md`
2. `docs/handoff/*-wip.md` ทุกไฟล์ และ `*-summary.md` ฉบับล่าสุด (ไม่มี summary → handoff ล่าสุด)
3. `docs/GLOSSARY.md`
4. เมื่อรู้ว่าจะทำเรื่องไหน อ่านเอกสารทุกฉบับของเรื่องนั้นก่อนลงมือ: design, แผน, ADR, handoff, security, postmortem

ไฟล์ที่เหลือไม่ต้องอ่าน แต่ต้องรู้ว่ามี ถ้าไม่มีโฟลเดอร์ `docs/` ให้ข้ามและบอกผู้ใช้ว่าไม่มี ห้ามเดาสถานะงานจากความจำหรือจาก git log อย่างเดียว

เอกสารทุกชนิดมีที่อยู่ใน `docs/` ตามตารางของ superripple:managing-docs

**ก่อนเข้า plan mode:** ถ้ายังไม่ได้ brainstorm ให้เรียก skill brainstorming ก่อน

จากนั้นประกาศว่า "ใช้ [skill] เพื่อ [วัตถุประสงค์]" แล้วทำตาม skill อย่างตรงตัว ถ้ามี checklist ให้สร้าง todo หนึ่งรายการต่อหนึ่งข้อ

## ลำดับงาน

งานสร้างหรือเปลี่ยนซอฟต์แวร์เดินตามลำดับนี้ เรียก skill ของแต่ละขั้นจริงๆ ไม่ทำจากความจำ:

| ขั้น | skill | ได้อะไร |
|---|---|---|
| 1. brainstorm | superripple:brainstorming | สรุป requirement ที่อนุมัติแล้ว |
| 2. grill | superripple:grill-with-docs | requirement ที่ซักจนไม่มีอะไรค้าง, `docs/GLOSSARY.md`, `docs/adr/` |
| 3. design | superripple:design → system-design, frontend-design, backend-design | `docs/design/<topic>-design.md`, `docs/design/UI/` |
| 4. รีวิวแบบ | superripple:scrutinize (design เรียกให้ ก่อนขออนุมัติ) | แบบที่อนุมัติแล้ว |
| 5. plan | superripple:writing-plans | `docs/plan/<topic>-plan.md` |
| 6. เทสต์ baseline | superripple:test-baseline | สภาพก่อนเริ่ม |
| 7. ลงมือ | superripple:subagent-driven-development หรือ superripple:executing-plans (โลจิก: test-driven-development, หน้าจอ: frontend-design) | โค้ด + `docs/handoff/` รายงาน |
| 8. เทสต์และตรวจ security | ชุดเทสต์เทียบ baseline + เดินเวิร์กโฟลว์หลักในเบราว์เซอร์ถ้ามีหน้าจอ (superripple:webapp-testing) + superripple:security-audit | `docs/security/` |
| 9. code review | superripple:branch-review | ข้อค้นพบที่แก้แล้ว |
| 10. handoff | superripple:handoff → superripple:finishing-a-development-branch | `docs/handoff/<topic>-summary.md` |

ขั้น 6–10 อยู่ในตัว skill ของขั้น 7 แล้ว ไม่มีขั้น spec requirement อยู่ใน design doc เริ่มกลางทางได้ถ้ามีอินพุตของขั้นนั้น ไม่ต้องย้อนไปขั้นก่อน

**งานเล็ก** คือแก้ไฟล์เดียว ไม่แตะโลจิก, API หรือฐานข้อมูล และคำขอบอกครบแล้ว (เปลี่ยนสีปุ่ม แก้ข้อความ) → ทำเลย แล้วตรวจด้วย superripple:verification-before-completion งานที่ขาดข้อใดข้อหนึ่งเดินครบทุกขั้น แต่ละขั้นสั้นได้

**ทางอื่นที่ไม่เริ่มที่ brainstorm:**

- "แก้บั๊กนี้" → superripple:debug-mantra หาสาเหตุ → superripple:test-driven-development แก้ → เสนอ superripple:post-mortem เก็บที่ `docs/postmortem/<topic>.md` (ใช้ที่นี่แทน JIRA ที่ skill นั้นตั้งไว้ และไม่เสนอ `management-talk` เพราะไม่มีในชุดนี้)
- "รีวิวให้หน่อย" → โค้ด, branch, PR หรือ diff: superripple:branch-review, แบบหรือแผน: superripple:scrutinize, หน้าจอ: superripple:frontend-design ขั้น 4–5
- งานหน้าจอทุกอย่าง (สร้าง แก้ ปรับ รีวิว) → superripple:frontend-design มันเรียก impeccable, shadcn และ web-design-guidelines ให้ตามลำดับ ไม่เรียกสามตัวนั้นตรงๆ เว้นแต่ผู้ใช้ระบุชื่อ
- งานสถาปัตยกรรมหรือออกแบบระบบ → superripple:design มันเรียก system-design และตัวอื่นให้ ปรับ interface ของโมดูลเดียวในโค้ดเดิม → superripple:codebase-design
- "ตรวจความปลอดภัย" → superripple:security-audit
- เขียน ย้าย หรือหาเอกสาร → superripple:managing-docs
- วนซ้ำที่เดิม หรือ context ใกล้เต็ม → superripple:qwenchance ระหว่างทำตามแผน การวนลูปแก้ด้วยการเปลี่ยนวิธี ไม่ใช่ถามผู้ใช้ และส่งต่องานเฉพาะเมื่อมีคำเตือน context จริง การนับสัญญาณครบ 2 ข้อไม่ใช่เหตุให้หยุดแผน

เมื่อมีหลาย skill ที่เกี่ยวข้อง ใช้ skill ด้านกระบวนการก่อน เพราะมันกำหนดแนวทาง แล้วค่อยใช้ skill ด้านการลงมือ (impeccable, shadcn ฯลฯ)

**เขียนโค้ดภาษาหรือเครื่องมือเหล่านี้ เรียก skill คู่กันทุกครั้ง** แม้ไม่ได้ทำตามแผน และใช้คู่กับ test-driven-development:

- **Rust** (`.rs`, `Cargo.toml`) → superripple:rust-skills ก่อนเขียน เปิดไฟล์ใน `rules/` ที่ตรงกับงาน (มีครบในเครื่อง ไม่ต้องดึงจากเน็ต) แล้วรัน `cargo clippy --workspace --all-targets -- -D warnings` หลังแก้ทุกครั้งก่อนบอกว่าเสร็จหรือ commit โปรเจกต์ที่มีคำเตือนอยู่ก่อน ใช้เกณฑ์ใน `references/stack-rules.md`
- **React / Next.js** → superripple:react-best-practices
- **SQL, schema, migration ของ PostgreSQL** → superripple:backend-design ก่อนเสมอ มันบอกว่าเปิด skill ฐานข้อมูลตัวไหน ขัดกันเมื่อไหร่ backend-design ชนะ แล้วเป็น postgresql-table-design แล้วเป็น supabase-postgres-best-practices
- **API** → superripple:backend-design ก่อน ไม่เรียก api-design-principles ตรงๆ
- **เปิดเว็บทดสอบในเบราว์เซอร์** → superripple:webapp-testing ลง Playwright ในโปรเจกต์ก่อน ตามวิธีใน superripple:frontend-design
- **ตัดสินใจเรื่องสถาปัตยกรรม** → เขียน ADR ตาม superripple:system-design

กฎที่เราใช้ต่างจาก skill ต้นทาง (เงิน การตั้งชื่อ serde clippy) อยู่ใน `references/stack-rules.md` อ่านแถวที่ตรงก่อนเขียนโค้ด

**ชื่อ skill:** ติดตั้งแบบปลั๊กอิน ชื่อขึ้นต้นด้วย `superripple:` ติดตั้งด้วย `npx skills add` ไม่มีคำนำหน้า `superripple:design` ก็คือ skill `design`

## สัญญาณเตือน

ถ้าคิดแบบนี้ แปลว่ากำลังหาเหตุผลเลี่ยง ให้หยุด:

| ความคิด | ความจริง |
|---------|---------|
| "นี่แค่คำถามง่ายๆ" | คำถามก็คืองาน ให้ตรวจหา skill |
| "ขอข้อมูลเพิ่มก่อน" | ตรวจ skill ก่อนถามเพื่อขอความชัดเจน |
| "ขอสำรวจโค้ดก่อน" | skill บอกว่าควรสำรวจอย่างไร ตรวจก่อน |
| "เช็ก git/ไฟล์แป๊บเดียว" | ไฟล์ไม่มีบริบทของบทสนทนา ให้ตรวจหา skill |
| "ขอรวบรวมข้อมูลก่อน" | skill บอกวิธีรวบรวมข้อมูล |
| "งานนี้ไม่ต้องใช้ skill จริงจัง" | ถ้ามี skill อยู่ ก็ใช้ |
| "จำ skill นี้ได้อยู่" | skill เปลี่ยนไปได้ ให้อ่านฉบับปัจจุบัน |
| "นี่ไม่นับเป็นงาน" | การลงมือทำคืองาน ให้ตรวจหา skill |
| "งานนี้ง่าย ข้าม grill/scrutinize/baseline ได้" | แตะโลจิก, API, ฐานข้อมูล หรือเกินหนึ่งไฟล์ = ไม่ใช่งานเล็ก ทำขั้นนั้นให้จบในไม่กี่บรรทัด ข้ามได้เมื่อผู้ใช้บอกให้ข้ามเท่านั้น |
| "skill นี้เกินความจำเป็น" | เรื่องง่ายกลายเป็นเรื่องยากได้ ใช้มัน |
| "ขอทำอย่างนี้ก่อนอย่างเดียว" | ตรวจก่อนทำอะไรทั้งนั้น |
| "แบบนี้รู้สึกว่าคืบหน้า" | การลงมือแบบไร้วินัยเสียเวลา skill ป้องกันเรื่องนี้ |
| "รู้อยู่แล้วว่าหมายถึงอะไร" | รู้แนวคิด ≠ ใช้ skill เรียกมันซะ |

## การปรับตามแพลตฟอร์ม

ถ้า harness ของคุณอยู่ในรายการนี้ ให้อ่านไฟล์อ้างอิงของมันเพื่อดูคำแนะนำพิเศษ:

- Claude Code: `references/claude-code-tools.md`
- Codex: `references/codex-tools.md`
- Gemini CLI: `references/gemini-tools.md`
- Pi: `references/pi-tools.md`
- Antigravity: `references/antigravity-tools.md`
- Hermes Agent: `references/hermes-tools.md`
- Muse: `references/muse-tools.md`

## คำสั่งของผู้ใช้

คำสั่งของผู้ใช้ (CLAUDE.md, AGENTS.md, GEMINI.md ฯลฯ และคำขอโดยตรง) มีอำนาจเหนือ skill และ skill มีอำนาจเหนือพฤติกรรมตั้งต้น ข้ามขั้นตอนของ skill ได้ก็ต่อเมื่อ human partner ของคุณบอกให้ข้ามอย่างชัดเจนเท่านั้น

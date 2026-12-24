---
name: managing-docs
description: "ใช้เมื่อจะเขียน ย้าย หรือหาเอกสารของโปรเจกต์ (Use when creating, moving or locating any project document) และเมื่อไม่แน่ใจว่าไฟล์ควรอยู่ที่ไหน keyword: docs, เอกสาร, design doc, plan, handoff, security report, post-mortem, ADR, glossary"
---

# การจัดการเอกสาร

เอกสารทุกชนิดมีที่อยู่เดียวใน `docs/` ของโปรเจกต์ ทุก skill ของ superripple ใช้ตารางนี้ ถ้า skill อื่นบอกที่อื่น ตารางนี้ชนะ ยกเว้นผู้ใช้หรือ CLAUDE.md ของโปรเจกต์กำหนดที่อื่นไว้

## ที่อยู่ของแต่ละชนิด

| ชนิด | ที่อยู่ | เขียนโดย |
|---|---|---|
| Requirement + design | `docs/design/<topic>-design.md` (requirement คือหัวข้อ 0) | `superripple:design` |
| แบบหน้าจอ (จาก Google Stitch หรือทำเอง) | `docs/design/UI/<screen>/` | ผู้ใช้, `superripple:frontend-design` |
| แผน | `docs/plan/<topic>-plan.md` | `superripple:writing-plans` |
| Handoff รายงาน | `docs/handoff/<หัวข้องาน>.md` | `superripple:handoff` |
| Handoff สรุปท้าย | `docs/handoff/<topic>-summary.md` | `superripple:handoff` |
| รายงาน security | `docs/security/<topic>-security.md`, ตรวจทั้งระบบ: `docs/security/audit-<YYYY-MM-DD>.md` | `superripple:security-audit` |
| Post-mortem | `docs/postmortem/<topic>.md` | `superripple:post-mortem` |
| บันทึกการตัดสินใจ | `docs/adr/<NNNN>-<slug>.md`, สารบัญ: `docs/adr/README.md` | `superripple:system-design` และ `superripple:backend-design` (สถาปัตยกรรม), `superripple:domain-modeling` (เรื่องอื่น) รูปแบบจาก `superripple:architecture-decision-records` |
| คำศัพท์ | `docs/GLOSSARY.md` | `superripple:domain-modeling` |

**อยู่นอก `docs/` ได้:** `PRODUCT.md` และ `DESIGN.md` ที่รากโปรเจกต์ กับโฟลเดอร์ `.impeccable/` เพราะเครื่องมือของ `superripple:impeccable` หาจากที่นั่น `DESIGN.md` ที่รากเป็นระบบหน้าตาทั้งโปรเจกต์ คนละไฟล์กับ `DESIGN.md` จาก Stitch ใน `docs/design/UI/<screen>/` ซึ่งเป็นแบบอ้างอิงของหน้าจอเดียว

`<topic>` คือชื่อฟีเจอร์แบบ kebab-case ภาษาอังกฤษ ตั้งครั้งเดียวตอน design แล้วใช้คำเดิมทุกโฟลเดอร์ เพื่อให้ค้นคำเดียวเจอทุกเอกสารของฟีเจอร์นั้น

ไม่มีเอกสารชนิด spec: requirement อยู่ใน design doc

## กฎ

1. **อ่านก่อนเขียน:** ดูว่ามีไฟล์ของ `<topic>` นี้อยู่แล้วไหม มี → แก้ไฟล์เดิมเฉพาะส่วนที่เปลี่ยน ไม่สร้างไฟล์ที่สองเรื่องเดียวกัน (handoff มีกฎเปิดไฟล์ใหม่ของตัวเอง)
2. **สร้างโฟลเดอร์เมื่อมีไฟล์แรก** ไม่สร้างโฟลเดอร์ว่างรอไว้
3. **เรื่องหนึ่งอยู่ที่เดียว** ที่อื่นลิงก์ไปหา ไม่ลอกเนื้อหา
4. **เอกสารต้องตรงกับโค้ด:** งานที่เปลี่ยนสิ่งที่ design หรือแผนเขียนไว้ แก้เอกสารนั้นใน commit เดียวกัน
5. **ห้ามใส่ secret** (รหัสผ่าน token key ข้อมูลส่วนตัวจริง) ในเอกสารใดๆ
6. **ไม่ลบเอกสารเก่าเอง** ที่ไม่ใช้แล้วให้ถามผู้ใช้ก่อน ยกเว้น `docs/handoff/<topic>-wip.md` ที่ย้ายเนื้อหาเข้าสรุปท้ายแล้ว ลบได้เลยตาม `superripple:handoff`

## เจอโครงสร้างเก่า

โปรเจกต์ที่มี `docs/specs/` หรือ `docs/plans/` อยู่แล้ว: อ่านเป็นอินพุตได้ตามปกติ ไฟล์ใหม่เขียนที่อยู่ใหม่ แล้วเสนอหนึ่งบรรทัดว่าจะย้ายของเก่าด้วย `git mv` ให้ไหม ไม่ย้ายเองโดยไม่ได้รับคำตอบ

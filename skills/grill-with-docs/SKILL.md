---
name: grill-with-docs
description: "ใช้หลัง brainstorming และก่อน design (Use after the requirements are agreed and before superripple:design) หรือเมื่อผู้ใช้อยากให้ซักแผน/แบบให้คมขึ้น keyword: grill, grill me, ซัก, ไล่ถาม, stress-test"
---

# ซัก requirement ก่อนออกแบบ (Grill with docs)

เรียก Skill tool สองครั้ง: `superripple:grilling` และ `superripple:domain-modeling` แล้วทำตามทั้งคู่พร้อมกัน: ซักทีละรอบตาม grilling และจดคำศัพท์ลง `docs/GLOSSARY.md` กับการตัดสินใจลง `docs/adr/` ทันทีที่แต่ละเรื่องสรุปได้

ถามทั้งชุดต่อรอบโดยตั้งใจ ต่างจาก brainstorming และ design ที่ถามทีละข้อ: ตอนนี้เป้าหมายชัดแล้ว คำถามที่ไม่ขึ้นต่อกันตอบพร้อมกันได้เร็วกว่า

## อินพุต

สรุป requirement ที่อนุมัติแล้วจาก `superripple:brainstorming` หรือแผน/แบบที่ผู้ใช้ชี้ เริ่มจากสิ่งที่ยังไม่ตัดสิน ไม่ถามเรื่องที่ตอบไปแล้วใน brainstorming, `docs/` หรือโค้ดซ้ำ

- **ถามเรื่อง requirement เท่านั้น:** พฤติกรรม ขอบเขต กรณีขอบ สิทธิ์ ข้อมูล และข้อจำกัด วิธีทำ (ภาษา framework ตาราง endpoint) เป็นของขั้น design
- **ไม่มีอะไรค้าง** (งานเล็กที่ requirement ชัดทุกข้อ): บอกหนึ่งบรรทัดว่าตรวจอะไรแล้วไม่มีคำถามค้าง แล้วไปขั้นถัดไป ไม่ต้องแต่งคำถาม

## จบเมื่อ

ผู้ใช้ยืนยันว่าเข้าใจตรงกัน จากนั้นสรุป requirement ฉบับล่าสุด (ของเดิม + คำตอบจากการซัก) แล้วเรียก `superripple:design` ส่งสรุปนั้นเข้าไป requirement ถูกบันทึกเป็นหัวข้อแรกของ design doc ไม่มีไฟล์ spec แยก

ถ้าผู้ใช้เรียก skill นี้เองกับแผนหรือแบบที่มีอยู่แล้ว ให้จบที่การแก้เอกสารนั้นตามที่สรุปได้

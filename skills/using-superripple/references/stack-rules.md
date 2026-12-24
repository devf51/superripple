# กฎตามเทคโนโลยี (Stack rules)

อ่านแถวที่ตรงกับไฟล์ที่งานแตะ ใช้ได้ทั้งคนเขียน ผู้ลงมือที่เป็น subagent และผู้รีวิว พาธนับจากโฟลเดอร์ `skills/` (สองชั้นเหนือไฟล์นี้) เปิดเฉพาะไฟล์กฎที่ตรงกับเรื่อง ไม่อ่านทั้งโฟลเดอร์

| งานแตะ | อ่านก่อนเขียนหรือรีวิว |
|---|---|
| Rust (`.rs`, `Cargo.toml`) | `rust-skills/SKILL.md` แล้วไฟล์ใน `rust-skills/rules/` ที่ตรง (มีครบในเครื่อง) |
| React / Next.js | `react-best-practices/SKILL.md` แล้วไฟล์ใน `react-best-practices/rules/` ที่ตรง |
| หน้าจอที่ใช้ shadcn/ui | `shadcn/SKILL.md` แล้วไฟล์ใน `shadcn/rules/` ที่ตรง และ `docs/design/UI/<screen>/notes.md` ของโปรเจกต์ |
| SQL, ตาราง, index, migration | `backend-design/SKILL.md` หัวข้อ 1 แล้วไฟล์ใน `supabase-postgres-best-practices/references/` ที่ตรง |
| endpoint หรือรูป JSON | `backend-design/SKILL.md` หัวข้อ 2 |
| เทสต์ในเบราว์เซอร์ | `webapp-testing/SKILL.md` และหัวข้อ "เปิดหน้าจอจริง" ของ `frontend-design/SKILL.md` |

## ที่เราใช้ต่างจากไฟล์ต้นทาง

ลำดับเมื่อขัดกัน: แบบแผนเดิมของโปรเจกต์ → design และ ADR → ไฟล์นี้และ `backend-design` → `postgresql-table-design` → `supabase-postgres-best-practices` และ skill อื่น

- **เงิน:** `numeric` ในฐานข้อมูล ชนิด decimal ในโค้ด ข้อความใน JSON ตัวอย่างที่เก็บเป็นเซ็นต์ใน `architecture-patterns` และ `rust-skills` ไม่ใช้
- **ชื่อ:** JSON เป็น camelCase ฐานข้อมูลเป็น snake_case ใน Rust ใช้ `#[serde(rename_all = "camelCase")]`
- **`#[serde(deny_unknown_fields)]`:** ใช้กับ config และ request ที่เรารับ ไม่ใช้กับ response ที่เราอ่าน เพราะฝั่งส่งเพิ่ม field ได้โดยไม่ขึ้นเวอร์ชัน
- **clippy:** คำสั่งและเกณฑ์อยู่ในหัวข้อ "clippy" ด้านล่าง กฎ `lint-build-warnings` พูดถึงการตั้งค่า CI ไม่ใช่เหตุให้เปลี่ยนคำสั่งนี้
- **trait หรือ interface:** มีเฉพาะจุดที่ข้ามไปฐานข้อมูล เครือข่าย หรือบริการภายนอก
- **เทสต์กับฐานข้อมูล:** ตามตาราง "เทสต์ที่ต้องพึ่งของข้างนอก" ใน `test-driven-development/SKILL.md`

## clippy

`cargo clippy --workspace --all-targets -- -D warnings` หรือคำสั่งของโปรเจกต์ รันหลังแก้ครั้งสุดท้ายและก่อน commit ทุกครั้ง

- **ก่อนเริ่มไม่มีคำเตือน:** ต้องได้ exit 0
- **ก่อนเริ่มมีคำเตือนอยู่แล้ว** (baseline จดไว้): รันแบบไม่มี `-- -D warnings` ต้องไม่มีคำเตือนใหม่เมื่อเทียบกับรายการของ baseline (คำสั่งด้านล่าง ต้องไม่พิมพ์อะไร) ไม่แก้คำเตือนเดิมในโค้ดที่งานไม่ได้แตะ และรายงานจำนวนเดิมแยกไว้
- ห้ามปิดคำเตือนด้วย `#[allow]` หรือ `#[expect]` โดยไม่มีเหตุผลกำกับ ใช้ `#[expect(..., reason = "...")]` ก่อน `#[allow]`

เก็บและเทียบรายการโดยตัดเลขบรรทัดออก (`<ledger>` คือโฟลเดอร์ workspace ของแผน):

```bash
clippy_list() {
  out=$(CARGO_TARGET_DIR=target/clippy-list cargo clippy --workspace --all-targets --message-format=short 2>&1) ||
    { printf '%s\n' "$out" >&2; return 1; }
  printf '%s\n' "$out" | grep ': warning:' | sed -E 's/:[0-9]+:[0-9]+:/:/' | sort
}
clippy_list > <ledger>/clippy-baseline.txt            # ตอนทำ baseline
clippy_list | comm -13 <ledger>/clippy-baseline.txt - # หลังแก้: พิมพ์เฉพาะคำเตือนใหม่
```

คัดลอกทั้งฟังก์ชัน ไม่ตัด `CARGO_TARGET_DIR` ออก: cargo พิมพ์คำเตือนจาก cache ในรูปแบบของครั้งก่อน ถ้าเคยรัน clippy แบบปกติไว้ รายการจะว่างทั้งที่มีคำเตือน มี error พิมพ์ออกมา = ไม่ผ่าน

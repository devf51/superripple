---
name: backend-design
description: "ใช้เมื่อออกแบบหรือเปลี่ยน API หรือฐานข้อมูล (Use when designing or changing an API, database schema, index or migration) keyword: backend, API, versioning, deprecation, REST, GraphQL, endpoint, auth, PostgreSQL, schema, ตาราง, index, migration, ออกแบบฐานข้อมูล"
---

# Backend Design (API + Database)

ออกแบบข้อมูลก่อน แล้วออกแบบ API จากข้อมูลนั้น ผลไปอยู่ใน **หัวข้อ 5 (API) และ 6 (Database)** ของ `docs/design/<topic>-design.md` ไม่เขียนโค้ด ไม่รัน migration

ฐานข้อมูลหลักคือ **PostgreSQL** โปรเจกต์ใช้ตัวอื่นอยู่แล้ว → ใช้ตัวเดิม ไม่ย้ายโดยไม่ถาม อยากใช้ตัวอื่นกับงานใหม่ → ต้องชี้ requirement ที่ PostgreSQL ทำไม่ได้

## ก่อนเริ่ม

เปิด `docs/design/<topic>-design.md` ไม่มี requirement ในหัวข้อ 0 และเป็นงานใหม่ → เรียก `superripple:design` แล้วให้มันเรียกกลับมาที่นี่ ผู้ใช้ขอเฉพาะ API หรือฐานข้อมูลชัดเจน แก้แบบที่มีอยู่ หรือกำลังลงมือตามแผน → ทำต่อได้เลย

## Skill ที่ใช้เป็นหลัก

| ตอนไหน | skill |
|---|---|
| ออกแบบตาราง | `superripple:postgresql-table-design` |
| ลงรายละเอียดฐานข้อมูล: index, query, lock, connection, สิทธิ์, RLS | `superripple:supabase-postgres-best-practices` เปิดเฉพาะไฟล์กฎใน `references/` ที่ตรงกับเรื่อง |
| ออกแบบ API | `superripple:api-design-principles` และ checklist ใน `assets/` |

เรียกจริงทุกครั้ง ไฟล์นี้เก็บเฉพาะสิ่งที่เราตัดสินไว้แล้วหรือสิ่งที่สาม skill นั้นไม่มี ขัดกันเมื่อไหร่ ไฟล์นี้ชนะ แล้วเป็น `postgresql-table-design` แล้วเป็น `supabase-postgres-best-practices`

**ข้อที่ไม่ใช้จาก `api-design-principles`** และ checklist ของมัน:

| ในนั้นเขียน | เราใช้ |
|---|---|
| `/api/v1/...`, เวอร์ชันใน header หรือ query | `/v1/...` |
| `page`, `page_size`, `total`, `pages` | cursor + `nextCursor` จำนวนรวมใส่เมื่อหน้าจอต้องแสดงจริง |
| รูป error `{"error": {...}}` พร้อม `timestamp`, `path`, `value` | `application/problem+json` และไม่ส่งค่าที่ผู้ใช้กรอกกลับไป |
| ชื่อ field แบบ snake_case | camelCase |
| เปิด introspection ของ GraphQL | เปิดเฉพาะตอนพัฒนา เว้นแต่เป็น API สาธารณะ |

**ข้ามส่วนที่เฉพาะ Supabase** เมื่อโปรเจกต์ไม่ได้ใช้ Supabase: `auth.uid()`, role `anon` / `authenticated` / `service_role` และการตั้งค่าในแดชบอร์ด กฎหลักของไฟล์นั้นยังใช้ได้ ให้แทน `auth.uid()` ด้วย `(select current_setting('app.current_user_id')::bigint)` (หรือ `::uuid` ให้ตรงกับชนิด id ของผู้ใช้) ที่แอปตั้งด้วย `SET LOCAL` ในแต่ละ transaction

**เขียน ADR ในขั้นนี้ด้วย** ลง `docs/adr/` ตามกฎใน `superripple:system-design` (ที่อยู่ เลข สถานะ สารบัญ) แม้ผู้ใช้ขอแค่หัวข้อ 5–6 หนึ่งไฟล์ต่อเรื่องที่ตัดสินในรอบนี้: ชนิดของ API และวิธี versioning, วิธียืนยันตัวตนและสิทธิ์, ชนิดของ id ที่ออกไปข้างนอก, วิธีกันการเขียนชนกัน, การแยกข้อมูลลูกค้า, ใช้ฐานข้อมูลอื่นที่ไม่ใช่ PostgreSQL เรื่องที่มี ADR อยู่แล้วไม่เขียนซ้ำ

## 1. ฐานข้อมูล

1. **จดคำถามที่ระบบจะถามข้อมูล** จากทุกเวิร์กโฟลว์: หาอะไร ด้วยเงื่อนไขอะไร เรียงอย่างไร บ่อยแค่ไหน index และรูปตารางมาจากรายการนี้
2. **ตารางแบบ normalize ก่อน** ซ้ำข้อมูลเฉพาะเมื่อชี้คำถามที่ช้าเกินรับได้
3. **ให้ฐานข้อมูลกันข้อมูลผิด:** `NOT NULL`, `UNIQUE`, `CHECK` และ `FOREIGN KEY` พร้อม `ON DELETE` ที่เลือกแล้ว ไม่พึ่งโค้ดแอปอย่างเดียว

| เรื่อง | ใช้ใน PostgreSQL |
|---|---|
| Primary key | `bigint GENERATED ALWAYS AS IDENTITY` หรือ `uuid` เมื่อ id ออกไปข้างนอกหรือสร้างจากหลายที่ (ดู UUID ด้านล่าง) |
| ข้อความ | `text` + `CHECK (length(...) <= n)` เมื่อมีขีดจำกัดจริง |
| เวลา | `timestamptz` เสมอ |
| เงิน | `numeric(p,s)` + คอลัมน์สกุลเงินเมื่อมีได้หลายสกุล ห้าม `float` และ `money` (ในโค้ดและ JSON ดู "เงิน" ด้านล่าง) |
| ชื่อ | snake_case ตัวเล็ก PK ชื่อ `id` FK ชื่อ `<สิ่งที่อ้างถึง>_id` ค่าสถานะตัวเล็ก เช่น `'pending'`, `'cancelled'` |
| สถานะที่มีค่าจำกัด | `text` + `CHECK (... IN (...))` |
| ข้อมูลรูปไม่แน่นอน | `jsonb` เฉพาะส่วนที่ไม่ใช้กรองหรือ join เป็นหลัก |
| Foreign key | สร้าง index เอง PostgreSQL ไม่สร้างให้ฝั่งที่อ้างถึง |
| unique ที่มีคอลัมน์เป็น NULL ได้ | `UNIQUE NULLS NOT DISTINCT` (ดูด้านล่าง) |
| ช่วงเวลาห้ามทับกัน | `EXCLUDE` (ดูด้านล่าง) |
| ค้นเฉพาะบางแถว / unique ที่มีเงื่อนไข | partial index เช่น `CREATE UNIQUE INDEX ON users (email) WHERE deleted_at IS NULL` |
| หลายลูกค้าในตารางเดียว | `tenant_id` ทุกตาราง อยู่หน้าสุดของ index และพิจารณา row-level security |

**เงิน:** ใช้ชนิด decimal ในโค้ดทุกภาษา (Rust `rust_decimal`, TypeScript ไลบรารี decimal, Python `Decimal`) ไม่แปลงเป็น `number` หรือ `f64` ระหว่างทาง ใน JSON ส่งเป็นข้อความพร้อมสกุล `{"amount": "1250.00", "currency": "THB"}` เพราะตัวเลขใน JSON กลายเป็น float ที่ฝั่งรับ บริการภายนอกที่ใช้หน่วยย่อย (เซ็นต์ สตางค์) แปลงที่จุดต่อกับบริการนั้นจุดเดียว โปรเจกต์เก็บเป็นหน่วยย่อยทั้งระบบอยู่แล้ว → ตามนั้น

**UUID:** PostgreSQL 18 ขึ้นไปใช้ `DEFAULT uuidv7()` มีในตัว ไม่ต้องลง extension เรียงตามเวลา index จึงไม่กระจายแบบ v4 ต่ำกว่า 18 ใช้ `gen_random_uuid()` เวลาที่สร้างอ่านออกได้จาก v7 ถ้าเวลานั้นเป็นความลับจริง ใช้ `gen_random_uuid()` และจดเหตุผล id ที่เดายากไม่ใช่การตรวจสิทธิ์

**UNIQUE กับ NULL:** ปกติ NULL ไม่เท่ากับ NULL แถวที่มี NULL จึงซ้ำกันได้ ทุก `UNIQUE` ที่มีคอลัมน์เป็น NULL ได้ต้องเลือก: ห้ามซ้ำแม้เป็น NULL → `NULLS NOT DISTINCT` (PostgreSQL 15 ขึ้นไป) ยอมให้ซ้ำ → เขียนเหตุผล

```sql
UNIQUE NULLS NOT DISTINCT (building_id, floor, name)
```

**จองซ้อน:** ช่วงเวลาที่ห้ามทับกัน (ห้อง คิว รถ กะงาน ช่วงราคา) ให้ฐานข้อมูลกันด้วย `EXCLUDE` ไม่ใช้ `SELECT` ดูก่อนแล้วค่อย `INSERT` เพราะสองคำขอพร้อมกันหลุดได้

```sql
CREATE EXTENSION IF NOT EXISTS btree_gist;  -- ต้องมี เพื่อใช้ = กับ room_id ใน gist

during tstzrange NOT NULL CHECK (
  NOT isempty(during) AND lower_inc(during) AND NOT upper_inc(during)
  AND lower(during) IS NOT NULL AND upper(during) IS NOT NULL),
CONSTRAINT booking_no_overlap
  EXCLUDE USING gist (room_id WITH =, during WITH &&) WHERE (status <> 'cancelled')
```

- ช่วงเป็น `[เริ่ม, จบ)` เสมอ จองต่อกันพอดีจึงไม่ชน และมี `CHECK` กันช่วงว่าง เพราะช่วงว่างไม่ทับกับอะไรเลย
- `WHERE` ตัดแถวที่ยกเลิกออก ช่วงนั้นจะจองใหม่ได้
- ชนแล้วได้ SQLSTATE `23P01` → API ตอบ `409`
- เพิ่มลงตารางที่มีข้อมูล: `EXCLUDE` ใช้ `NOT VALID` ไม่ได้ ต้องแก้แถวที่ทับกันก่อน และตารางถูกล็อกระหว่างสร้าง

4. **index ทุกตัวชี้ไปที่คำถามในข้อ 1** คอลัมน์ที่เทียบเท่ากับ (`=`) มาก่อนคอลัมน์ช่วงหรือเรียง
5. **การเขียนพร้อมกัน:** จุดที่สองคนแก้แถวเดียวกันได้ (จองของ ตัดสต็อก ตัดเงิน) ระบุวิธีกัน: `UNIQUE`, `EXCLUDE`, `UPDATE ... WHERE` ที่ตรวจเงื่อนไขในตัว, `SELECT ... FOR UPDATE` หรือคอลัมน์ version
6. **ข้อมูลส่วนตัว:** ตารางไหนมี เก็บนานเท่าไร ลบอย่างไร

### Migration บนตารางที่มีข้อมูล

- ลำดับ expand → ย้ายข้อมูล → contract: โค้ดรุ่นเก่าและใหม่ต้องทำงานกับ schema ระหว่างทางได้ทั้งคู่ การลบหรือเปลี่ยนชื่อคอลัมน์อยู่คนละ deploy กับโค้ดที่เลิกใช้มัน
- `CREATE INDEX CONCURRENTLY` (อยู่ใน transaction ไม่ได้), `ADD CONSTRAINT ... NOT VALID` แล้ว `VALIDATE CONSTRAINT`, ตั้ง `lock_timeout`, เติมข้อมูลเป็นชุด
- ทุก migration ระบุวิธีย้อน และอะไรที่ย้อนไม่ได้ ข้อหลังถามผู้ใช้ก่อน

## 2. API

1. **REST + JSON เป็นค่าเริ่มต้น** GraphQL, gRPC, WebSocket หรือ SSE เมื่อชี้เวิร์กโฟลว์ที่ต้องใช้ โปรเจกต์มีแบบแผนอยู่แล้ว → ตามนั้น
2. **ชื่อ endpoint เป็นทรัพยากรที่ผู้ใช้รู้จัก** ไม่ใช่ชื่อตาราง
   **ชื่อ field ใน JSON เป็น camelCase** (`createdAt`) ทั้ง request, response และ query แปลงจาก snake_case ของฐานข้อมูลที่ชั้น API จุดเดียว โปรเจกต์ใช้แบบอื่นอยู่แล้ว → ตามนั้น
3. **ทุก endpoint ตอบให้ครบ:** ใครเรียกได้ (และตรวจว่าเป็นเจ้าของแถวนั้นอย่างไร), input พร้อมกฎตรวจ, ผลสำเร็จ, error แต่ละกรณี
4. **รูป error เดียวทั้งระบบ** (เช่น `application/problem+json`) ไม่ส่ง stack trace หรือข้อความจากฐานข้อมูลออกไป
5. **รายการที่โตได้ต้องแบ่งหน้า** ด้วย cursor จากคอลัมน์ที่มี index และมีเพดานต่อหน้า
6. **คำสั่งที่เรียกซ้ำแล้วเสียหาย** (จ่ายเงิน สร้างออเดอร์ webhook) มี idempotency key ที่ฐานข้อมูลบังคับด้วย `UNIQUE`
7. **เรียกบริการภายนอก:** timeout ทุกครั้ง retry เฉพาะคำสั่งที่ซ้ำได้ และบอกว่าผู้ใช้เห็นอะไรเมื่อปลายทางล่ม งานที่นานกว่าหนึ่งคำขอไปทำเบื้องหลังและมีทางดูสถานะ
8. **login, ส่งรหัส, ค้นหา, อัปโหลด** มี rate limit และเพดานขนาด

### Versioning

- **ใส่เวอร์ชันตั้งแต่วันแรก** ใน URL: `/v1/...` เฉพาะเลขหลัก โปรเจกต์มีวิธีอื่นอยู่แล้ว → ตามนั้น GraphQL ไม่ใส่เวอร์ชัน เพิ่ม field ใหม่แล้วเลิกของเก่าแทน
- **เปลี่ยนแล้วไม่พัง ทำในเวอร์ชันเดิม:** เพิ่ม endpoint, เพิ่ม field ใน response, เพิ่ม input ที่ไม่บังคับ client ของเราจึงต้องไม่พังเมื่อเจอ field ที่ไม่รู้จัก: ใน Rust ไม่ใส่ `deny_unknown_fields` กับ response ที่อ่าน ใส่ได้กับ config และ request ที่รับ
- **เปลี่ยนแล้วพัง ต้องขึ้นเวอร์ชันใหม่:** ลบหรือเปลี่ยนชื่อ field, เปลี่ยนชนิดหรือความหมาย, เพิ่ม input บังคับ, ตรวจ input เข้มขึ้น, เปลี่ยนรหัส error หรือค่าเริ่มต้น, เพิ่มค่าใหม่ใน enum ที่ client ต้องรู้จักครบ
- เปิดพร้อมกันไม่เกินสองเวอร์ชันหลัก และใช้โลจิกชุดเดียวกัน ต่างกันแค่ชั้นแปลง request/response

### การเลิกใช้ API

ห้ามลบหรือเปลี่ยน endpoint ที่มีคนเรียกโดยไม่ผ่านขั้นเหล่านี้ตามลำดับ:

1. **ของใหม่ใช้ได้ก่อน** พร้อมเอกสารวิธีย้าย
2. **ประกาศ:** `deprecated: true` ใน OpenAPI หรือ `@deprecated(reason: ...)` ใน GraphQL และ response ของตัวเก่ามี header:

   ```
   Deprecation: @1798761600
   Sunset: Fri, 31 Dec 2027 23:59:59 GMT
   Link: <https://example.com/docs/migrate-v2>; rel="deprecation"
   ```

   `Deprecation` (RFC 9745) คือวันที่เริ่มเลิกใช้ เป็น `@` ตามด้วย Unix timestamp `Sunset` (RFC 8594) คือวันที่ปิดจริง เป็นวันที่แบบ HTTP และต้องไม่มาก่อน `Deprecation`
3. **นับการเรียกแยกตาม client** เพื่อรู้ว่าใครยังไม่ย้าย และติดต่อรายนั้น
4. **ปิดเมื่อครบกำหนดและยอดเรียกเป็นศูนย์** ยังมีคนเรียก → ถามผู้ใช้ ปิดแล้วตอบ `410 Gone` พร้อมลิงก์ไปของใหม่

ระยะเวลา: client ภายนอกถามผู้ใช้ แนะนำอย่างน้อย 6 เดือน มีแต่ client ของเราเอง: จนทุกตัว deploy รุ่นที่เลิกเรียกแล้ว แอปมือถือนับรวมรุ่นเก่าที่ผู้ใช้ยังไม่อัปเดต

## ผลลัพธ์

```markdown
### 5. API

| Method | Endpoint | หน้าที่ | ใครเรียกได้ | Error ที่ตอบ |
|---|---|---|---|---|

<ต่อ endpoint ที่ไม่ใช่ CRUD ธรรมดา: ตัวอย่าง request/response และกฎตรวจ input>

Versioning: <วิธี และเวอร์ชันที่เปิดอยู่>
เลิกใช้: <endpoint ที่กำลังเลิก, วัน Deprecation / Sunset, ตัวแทน, ใครยังเรียก> (ยังไม่มี: เขียนระยะเวลาแจ้งล่วงหน้าที่ตกลงกัน)

### 6. Database (PostgreSQL <เวอร์ชัน>)

| ตาราง | คอลัมน์ (ชนิด, PK, FK, NOT NULL, UNIQUE, CHECK) | ความสัมพันธ์ |
|---|---|---|

| Index | รองรับคำถาม |
|---|---|

Migration: <ลำดับ และวิธีย้อน> (ฐานข้อมูลใหม่: `- ไม่มีข้อมูลเดิม`)
```

## ตรวจก่อนส่ง

- ทุกเวิร์กโฟลว์มี endpoint และทุก endpoint มีที่เก็บข้อมูล ตารางที่ไม่มีเวิร์กโฟลว์ใช้ ตัดทิ้ง
- เปลี่ยน id ใน URL เป็นของคนอื่นแล้วถูกปฏิเสธที่ชั้นไหน ตอบได้ทุก endpoint
- โลจิกทุกข้อ (คำนวณ ตรวจ input สิทธิ์) ทดสอบได้ ระบุว่าทดสอบกับ PostgreSQL จริงหรือ unit test ตามตาราง "เทสต์ที่ต้องพึ่งของข้างนอก" ใน `superripple:test-driven-development`
- ทุก `UNIQUE` ที่มีคอลัมน์เป็น NULL ได้ เลือกแล้วว่า NULL ซ้ำได้ไหม และทุกช่วงเวลาที่ห้ามทับกันมี `EXCLUDE`
- ไม่มี `auth.uid()` หรือ role ของ Supabase ในโปรเจกต์ที่ไม่ได้ใช้ Supabase
- ทุกการเปลี่ยน endpoint เดิมบอกได้ว่าพัง client ไหม และถ้าพังมีแผนเลิกใช้
- ทุกเรื่องในรายการ ADR ที่ตัดสินในรอบนี้มีไฟล์ใน `docs/adr/` และมีแถวในสารบัญ design doc ลิงก์ไปหา ตารางเหตุผลใน design doc ใช้แทนไม่ได้
- ผลงานนี้ส่งต่อให้ `superripple:security-audit` ตรวจหลังลงมือ จดจุดเสี่ยงที่รู้แล้วไว้ใน design

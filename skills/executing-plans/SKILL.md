---
name: executing-plans
description: "ใช้เมื่อมีแผนเขียนไว้แล้วและต้องลงมือทำตามแผนเองใน session นี้ (Use when executing a written plan yourself) — human partner สั่งให้ทำตามแผน/ทำต่อ/implement the plan หรือไม่มีเครื่องมือ subagent หรืองานในแผนผูกกันแน่น (tightly coupled tasks)"
---

# การลงมือทำตามแผน

ทำตามแผนด้วยตัวเอง ทีละงาน ใน session นี้: ไม่มี subagent ผู้ลงมือต่องาน ไม่มีผู้รีวิวต่องาน และมีการรีวิวด้วย context หน้าใหม่ของทั้ง branch หนึ่งครั้งตอนท้าย

**ทำไมถึงทำในนี้:** Subagent-driven development จ่ายค่าผู้ลงมือหน้าใหม่และผู้รีวิวหน้าใหม่ในทุกงาน แต่ละตัวอ่านโค้ดเบสใหม่จากศูนย์ การลงมือในนี้จ่ายค่า context เดียว (ของคุณ) บวกการรีวิวหน้าใหม่หนึ่งครั้งตอนท้าย สิ่งที่เสียไปคือ context หน้าใหม่ต่องานและสายตาคู่ที่สองต่องาน skill นี้รักษาสิ่งที่สองอย่างนั้นให้ได้ด้วยวิธีอื่น: brief คือข้อกำหนด, ledger คือความจำของคุณ, TDD (โลจิก) และการเทียบกับแบบ (UI) คือด่านต่องาน และผู้รีวิวสุดท้ายคือสายตาคู่ที่สอง

**หลักการ:** แผนคิดไว้แล้ว ทำตามอย่างตรงตัว พิสูจน์แต่ละขั้นด้วยเทสต์ที่คุณเห็นล้มเหลวแล้วจึงผ่าน (หน้าตาตามแบบ: build และการเทียบกับแบบ) และทิ้งบันทึกที่อยู่รอดแม้คุณลืม

**การเล่า:** ระหว่างการเรียกเครื่องมือ เล่าไม่เกินหนึ่งบรรทัดสั้นๆ — ledger และผลของเครื่องมือเป็นบันทึก

**ทำต่อเนื่อง:** ห้ามหยุดถาม human partner ระหว่างงาน พวกเขาเลือกทำในนี้เพื่อประหยัด ไม่ใช่เพื่อตอบ "ไปต่อไหม?" หลังทุกงาน ทำทุกงานจากแผนโดยไม่หยุด

**ตัดสิน ไม่ใช่หยุดค้าง** ความขัดแย้ง ความกำกวม ข้อบกพร่องของแผน — ตัดสินมัน design คืออำนาจที่ผูกมัด แผนคือข้อโต้แย้งของมัน และดุลยพินิจของคุณตัดสินสิ่งที่ทั้งสองไม่ตอบ บันทึกทุกการตัดสินใจใน ledger เป็น `Ruling: <สิ่งที่ตัดสิน> — <ทำไม> — <ถ้าผิดเสียอะไร>` แล้วทำต่อ การเบี่ยงจากแผนโดยไม่มี ruling ใน ledger คือการตัดสินใจแบบลับๆ

มีสี่อย่างที่หยุดคุณ และมีแค่นี้: การทำที่ย้อนกลับไม่ได้หรือทำลายล้าง การกระทำที่อ่อนไหวด้านความปลอดภัย ผลข้างเคียงนอก worktree นี้ที่ธรรมเนียมบอกให้ถามก่อน (merge, push ไป branch ที่ใช้ร่วมกัน, publish) และแผนที่พังจนทุกทางข้างหน้าเป็นการเดา สำหรับเรื่องเหล่านั้น หยุดและถาม

คำสั่ง "หยุดแล้วถามผู้ใช้" ใน skill อื่นที่เรียกระหว่างแผน ไม่ใช่เหตุข้อที่ห้า ตัดสินเองแล้วจด `Ruling:`

- **ลองแล้วไม่ได้ ~3 ครั้ง** (qwenchance): เปลี่ยนวิธี ไม่ลองแบบเดิมซ้ำ หมดวิธีแล้ว → จอดข้อนั้นและไปงานที่ไม่ขึ้นกับมัน
- **ทำซ้ำบั๊กไม่ได้** (debug-mantra): ไม่เดาวิธีแก้ จดสิ่งที่ลองและหลักฐานที่ขาด จอดไว้ในส่วน "ที่ค้าง" ของ handoff แล้วทำงานที่ไม่ขึ้นกับมันต่อ
- **ไม่ได้ระบุ registry** (shadcn): ใช้ตาม `notes.md` ของหน้าจอหรือ `components.json` ไม่มีทั้งคู่ → `@shadcn`

## เมื่อไหร่ควรใช้

- คุณมีแผนจาก superripple:writing-plans และ human partner เลือกให้ทำในนี้ตอนส่งต่อ
- harness ของคุณไม่มีเครื่องมือ subagent (ดูเอกสารอ้างอิงตามแพลตฟอร์มใน `../using-superripple/references/`) ห้ามแต่งการส่งงานขึ้นมา ทำตามแผนที่นี่
- งานในแผนผูกกันแน่น (งานหลังใช้หรือแก้สิ่งที่งานก่อนเพิ่งทำเกือบทุกงาน): ทำที่นี่ ไม่ใช้ superripple:subagent-driven-development เพราะ context เดียวเห็นทุกงาน งานที่เป็นอิสระต่อกันทำที่นี่ก็ได้

แผนที่ระบุครบทำให้การลงมือในนี้เป็นการถอดความบวกการทดสอบ: ทำงานได้ดีบนโมเดลระดับกลางของ session และจุดเดียวที่โมเดลเก่งที่สุดคุ้มค่าคือรีวิวสุดท้าย ซึ่ง skill นี้ส่งแยกต่างหาก บอก human partner เมื่อพวกเขาเลือกทำในนี้

เลือก superripple:subagent-driven-development เมื่อ human partner ต้องการด่านรีวิวทุกงาน หรือเมื่อแผนยาวจนงานท้ายๆ จะรันบน context ที่ถูกบีบอัด การลงมือในนี้กับแผนยาวยังใช้ได้ — ledger คือสิ่งที่ทำให้กู้คืนได้ — แต่งานสุดท้ายได้รับตัวคุณน้อยที่สุด

## กระบวนการ

```dot
digraph process {
    rankdir=TB;

    subgraph cluster_per_task {
        label="Per Task";
        "task-start: brief + BASE; read the brief" [shape=box];
        "Work the steps in order: TDD for logic, design match for UI, run every verification" [shape=box];
        "Step output matches plan's Expected?" [shape=diamond];
        "Plan wrong? Rule and ledger. Code wrong? debug-mantra" [shape=box];
        "Commit as the plan's commit steps say" [shape=box];
        "Completion contract met?" [shape=diamond];
        "task-done: run tests, ledger the result; mark todo complete" [shape=box];
    }

    "Setup: worktree, workspace + ledger, read plan + design, test baseline, pre-flight scan" [shape=box];
    "More tasks remain?" [shape=diamond];
    "Full suite + build against baseline, then security-audit on the branch diff" [shape=box];
    "Final branch-review (fresh reviewers if you have them)" [shape=box];
    "Re-grade, then: Critical/Important → ONE fix pass, each fix RED→GREEN + green suite; Minor → ledger" [shape=box];
    "Summary handoff, then delete this plan's workspace" [shape=box];
    "Use superripple:finishing-a-development-branch" [shape=box style=filled fillcolor=lightgreen];

    "Setup: worktree, workspace + ledger, read plan + design, test baseline, pre-flight scan" -> "task-start: brief + BASE; read the brief";
    "task-start: brief + BASE; read the brief" -> "Work the steps in order: TDD for logic, design match for UI, run every verification";
    "Work the steps in order: TDD for logic, design match for UI, run every verification" -> "Step output matches plan's Expected?";
    "Step output matches plan's Expected?" -> "Plan wrong? Rule and ledger. Code wrong? debug-mantra" [label="no"];
    "Plan wrong? Rule and ledger. Code wrong? debug-mantra" -> "Work the steps in order: TDD for logic, design match for UI, run every verification";
    "Step output matches plan's Expected?" -> "Commit as the plan's commit steps say" [label="yes, last step"];
    "Commit as the plan's commit steps say" -> "Completion contract met?";
    "Completion contract met?" -> "Work the steps in order: TDD for logic, design match for UI, run every verification" [label="no - finish the task"];
    "Completion contract met?" -> "task-done: run tests, ledger the result; mark todo complete" [label="yes"];
    "task-done: run tests, ledger the result; mark todo complete" -> "More tasks remain?";
    "More tasks remain?" -> "task-start: brief + BASE; read the brief" [label="yes"];
    "More tasks remain?" -> "Full suite + build against baseline, then security-audit on the branch diff" [label="no"];
    "Full suite + build against baseline, then security-audit on the branch diff" -> "Final branch-review (fresh reviewers if you have them)";
    "Final branch-review (fresh reviewers if you have them)" -> "Re-grade, then: Critical/Important → ONE fix pass, each fix RED→GREEN + green suite; Minor → ledger";
    "Re-grade, then: Critical/Important → ONE fix pass, each fix RED→GREEN + green suite; Minor → ledger" -> "Summary handoff, then delete this plan's workspace";
    "Summary handoff, then delete this plan's workspace" -> "Use superripple:finishing-a-development-branch";
}
```

## การตั้งค่า

ให้แน่ใจว่างานเกิดใน workspace ที่แยกออกมา: ใช้ superripple:using-git-worktrees เพื่อสร้างหรือตรวจของที่มีอยู่ ห้ามเริ่มลงมือบน branch main/master โดยไม่ได้รับความยินยอมที่ชัดเจนจาก human partner

ความจำของบทสนทนาไม่รอดจากการบีบอัด ผู้ลงมือในนี้ที่เสียตำแหน่งจะทำงานซ้ำที่มี commit อยู่แล้ว — ความล้มเหลวเดียวกับ controller ที่ส่งงานซ้ำ แต่จ่ายใน context ของคุณเอง ติดตามความคืบหน้าในไฟล์ ledger ไม่ใช่แค่ใน todo todo ของ harness คือมุมมองสด ส่วน ledger คือบันทึก

workspace และ ledger ใช้ร่วมกับ superripple:subagent-driven-development — ไดเรกทอรีและรูปแบบเดียวกัน — ดังนั้นแผนเปลี่ยนผู้ลงมือกลางทางได้ และตัวใหม่ทำต่อจาก ledger เดียวกัน

- แต่ละแผนมี workspace ของตัวเอง: ตอนเริ่ม skill รัน `../subagent-driven-development/scripts/sdd-workspace PLAN_FILE` ด้วยพาธสัมบูรณ์ จาก working tree ที่คุณลงมืออยู่ — มันพิมพ์ไดเรกทอรีที่ git ไม่ติดตามของแผน (`<repo-root>/.superripple/sdd/<plan-basename>/`) ซึ่งเป็นที่อยู่ของทุกชิ้นงานของแผน "นี้": ledger, brief, แพ็กเกจรีวิว ไดเรกทอรีของแผนอื่นไม่ใช่ที่ของคุณที่จะอ่านหรือเขียน
- ตรวจ ledger ของแผนนี้ที่ `<workspace>/progress.md` ถ้าบรรทัดแรกระบุไฟล์แผนของคุณ งานที่มีบรรทัด `Task <N>: complete` เสร็จแล้ว — อย่าทำซ้ำ ทำต่อที่งานแรกที่ไม่มีบรรทัดนั้น commit ของมันมีอยู่ใน git แม้ context ของคุณจะจำไม่ได้ว่าทำ: หลังการบีบอัด เชื่อ ledger และ `git log` มากกว่าความทรงจำของคุณ ledger ที่บรรทัดแรกระบุไฟล์แผนอื่นคือความคืบหน้าของแผนอื่น: ปล่อยไว้ แล้วเริ่มของคุณใหม่
- สร้าง ledger โดยให้ตัวตนเป็นบรรทัดแรก: `# SDD ledger — plan: <พาธไฟล์แผน>`
- `git clean -fdx` จะทำลาย workspace (มันเป็นที่ทิ้งงานที่ git ไม่ติดตาม) ถ้าเกิดขึ้น ให้กู้จาก `git log`

อ่านแผนหนึ่งครั้ง จดบริบทและข้อจำกัดทั่วไป และสร้าง todo หนึ่งอันต่องาน ถ้าแผนระบุ Design ให้อ่านด้วย: design คืออำนาจที่แผนอ้างเหตุผล และความขัดแย้งในแผนถูกตัดสินตามมัน (หัวข้อ 0 Requirement ชนะหัวข้ออื่น) แผนที่ไม่มี design ที่เข้าถึงได้ ให้จดใน ledger ว่าเป็นอย่างนั้น — ruling ที่ทำโดยไม่มี design เป็นแบบชั่วคราว

**SUB-SKILL ที่ต้องใช้:** โหลด superripple:test-driven-development ตอนนี้ ก่อนงานที่ 1 มันควบคุมทุกขั้นของทุกงานด้านล่าง แผนที่ขั้นตอนบอก "เขียนเทสต์ที่ล้มเหลวก่อน" อยู่แล้วก็ไม่ได้ยกเว้นคุณจากการอ่านมัน แผนมีงาน UI → โหลด superripple:frontend-design ด้วย และอ่าน `../using-superripple/references/stack-rules.md` แถวที่ตรงกับไฟล์ที่แผนแตะ

**SUB-SKILL ที่ต้องใช้:** รัน superripple:test-baseline และบันทึกบรรทัด `Baseline:` ลง ledger ก่อนงานที่ 1 ถ้า using-git-worktrees รันให้แล้วและยังไม่มี commit ใหม่ ใช้ผลนั้น

ก่อนงานที่ 1 สแกนแผนหาความขัดแย้งระหว่างงาน บล็อก Interfaces ของแผนบอกว่าต้องดูตรงไหน: สำหรับทุกงานที่ใช้สิ่งที่งานก่อนหน้าผลิต หนึ่งแถวใน ledger — สองงาน สิ่งที่งานหนึ่งผลิตเทียบกับสิ่งที่อีกงานใช้ และสิ่งที่คุณพบ งานที่ไม่ใช้อะไรร่วมกันไม่มีแถว แผนที่งานไม่ใช้อะไรร่วมกันได้บรรทัดเดียว `Pre-flight: no shared interfaces` ตัดสินแต่ละความขัดแย้งที่แถวเผยโดยใช้ design เป็นอำนาจที่ผูกมัด บันทึก ruling ข้างแถวของมัน และเริ่มงานที่ 1 ตัวข้อความของแต่ละงานถูกตรวจตอนอ่าน brief ของมัน ไม่ใช่ที่นี่

## วงจรของงาน

ทุกอย่างที่คุณพิมพ์ และผลของเครื่องมือทุกอัน อยู่ใน context ของคุณตลอดที่เหลือของ session เปลี่ยนเส้นทางผลเทสต์ที่ยาวไปไฟล์ใน workspace และอ่านหาง อ่าน brief ไม่ใช่ทั้งแผน

### 1. รับงาน

- รัน `scripts/task-start PLAN_FILE N` ของ skill นี้ด้วยพาธสัมบูรณ์ จาก working tree ที่คุณลงมืออยู่ มันพิมพ์พาธของ brief และ BASE (commit ที่ช่วงของงานตัดออกมา) ในการเรียกเดียว อ่าน brief ของทุกงาน รวมงานที่คุณจำได้จากตอนตั้งค่า: สิ่งที่คุณจำเป็นสรุป brief มีค่า signature และเทสต์เคสที่แน่นอน
- ทำเครื่องหมาย todo ของงานเป็น in_progress

ทุกการเรียกเครื่องมือคือ turn ที่อ่าน context ทั้งหมดของคุณซ้ำ งานบัญชีไปพร้อมกับงาน — เติม ledger ในการเรียกเดียวกับ commit ไม่ใช่ในการเรียกของมันเอง

### 2. ทำตามขั้นตอน

ขั้นตอนของแผนเรียงตาม RED-GREEN อยู่แล้ว ทำตามลำดับนั้นภายใต้ superripple:test-driven-development ที่โหลดตอนตั้งค่า งานหน้าตาตามแบบไม่มีขั้นเทสต์: ทำตาม superripple:frontend-design ช่วงลงมือ โค้ดของขั้นเทสต์ถูกเขียนก่อนและรันก่อน การดูมันล้มเหลวคือขั้นตอน ไม่ใช่พิธีกรรม — เทสต์ที่ผ่านก่อนที่การทำงานจริงจะมีอยู่คือข้อค้นพบเกี่ยวกับเทสต์

ทุกขั้นที่รันคำสั่งมีบรรทัด `คาดหวัง:` (หรือ `Expected:`) รันคำสั่ง อ่านผล และเปรียบเทียบ สามผลลัพธ์:

- **ตรง** ขั้นถัดไป
- **โค้ดผิด** ใช้ superripple:debug-mantra หาสาเหตุ ห้ามปะอาการเพื่อให้ผลของขั้นตรง
- **แผนผิด** — ขั้นหนึ่งขัดกับ design, interface จากงานก่อนหน้าไม่ตรงกับที่งานนี้ใช้, คำสั่งที่ใช้ไม่ได้ ตัดสินการเปลี่ยนแปลงเล็กที่สุดที่ตรง design บันทึกใน ledger เป็น `Task <N>: Ruling: <ข้อค้นพบ> — <สิ่งที่ตัดสินและเหตุผล>` และทำต่อ ruling ถูกส่งต่อ ไม่ใช่จำ: งานหลังๆ ที่แตะ interface เดียวกันอ่านมันจาก ledger

Commit ตามที่ขั้น commit ของแผนบอก งานที่ครอบคลุมหลาย commit ไม่เป็นไร BASE คือสิ่งที่ช่วงรีวิวตัดออกมา ไม่ใช่ `HEAD~1`

### 3. สัญญาความสมบูรณ์

ก่อนบรรทัด ledger ของงาน ทุกข้อต่อไปนี้ต้องเป็นจริง พร้อมหลักฐานใน session นี้ — ไม่ใช่อนุมานจาก diff ที่ดูถูกต้อง:

- ทุกเทสต์ที่ brief ระบุมีอยู่และรันในงานนี้ และคุณอ่านผลแล้ว
- การรันเทสต์สุดท้ายของงานผ่าน — `task-done` คือการรันนั้น และมันเขียนคำสั่งกับผลลงในบรรทัด ledger
- งานที่แตะหน้าตา: build ผ่าน เทียบกับแบบแล้วและจดสิ่งที่ต่าง และรัน critique, polish แล้วตรวจท้ายด้วย web-design-guidelines แล้ว
- งานที่แตะ Rust: ใช้ superripple:rust-skills ตอนเขียน และ `cargo clippy --workspace --all-targets -- -D warnings` (หรือคำสั่งของโปรเจกต์) exit 0 หลังแก้ครั้งสุดท้าย ถ้า `Baseline clippy` ไม่ใช่ 0: ไม่มีคำเตือนใหม่เทียบกับ `clippy-baseline.txt`
- ทุกบรรทัด `คาดหวัง:` / `Expected:` ใน brief ถูกเทียบกับผลจริง
- ทุกการเบี่ยงจาก brief มีบรรทัด `Ruling:` ใน ledger

**SUB-SKILL ที่ต้องใช้:** superripple:verification-before-completion ควบคุมการอ้าง ถ้าขาดข้อใด งานยังไม่สมบูรณ์: ทำให้จบ

### 4. จบงาน

**ตรวจความปลอดภัยเร็วๆ ก่อนบันทึกว่างานเสร็จ:** ดู diff ของงานนี้ (`BASE..HEAD`) เทียบกับรายการสั้นนี้ เฉพาะส่วนที่งานแตะ: input จากภายนอกที่ไม่ผ่านการตรวจ, การยืนยันตัวตนและสิทธิ์, secret หรือข้อมูลอ่อนไหวในโค้ดและ log, SQL/command injection, ข้อมูลรั่วข้ามผู้ใช้, dependency ใหม่ ไม่ส่ง subagent ไม่สร้างไฟล์เพิ่ม เจอปัญหา → แก้ด้วย TDD ก่อน หรือถ้าแก้ไม่ได้ในงานนี้ ลงในส่วน "ที่ค้าง" ของ handoff และใน ledger ไม่เกี่ยว (งานไม่แตะข้อใดเลย) → ข้ามได้ บันทึกว่า "ไม่เกี่ยว" นี่คือการตรวจเร็วของงานเดียว การตรวจทั้ง branch ด้วย `superripple:security-audit` เกิดครั้งเดียวตอนปิดแผน

รัน `scripts/task-done PLAN_FILE N BASE -- <คำสั่งเทสต์>` ของ skill นี้ด้วยพาธสัมบูรณ์ จาก working tree ที่คุณลงมืออยู่ พร้อมคำสั่งเทสต์ที่ brief ระบุสำหรับทั้งงาน (งานหน้าตาล้วน: คำสั่ง build) มันรันเทสต์ เก็บผลเต็มใน workspace พิมพ์หาง และ — เฉพาะเมื่อผ่าน — ต่อบรรทัดความสมบูรณ์ลง ledger:

`Task <N>: complete (commits <base7>..<head7>, tests: <command> → <result>)`

การรันที่ล้มเหลวไม่บันทึกอะไร งานยังไม่สมบูรณ์ เมื่อบันทึกแล้ว ทำเครื่องหมาย todo เสร็จ

**ห้ามบันทึกว่างานเสร็จโดยไม่มีหลักฐาน:** ก่อนเขียนบรรทัด `complete` ให้รันคำสั่งใน "เสร็จเมื่อ" ของงานนั้นจริง แล้วแนบผลที่เห็นลง ledger ถ้าแผนไม่มีข้อนี้หรือรันไม่ได้ ให้บันทึกว่า "ยังไม่ยืนยัน" พร้อมเหตุผล ห้ามเขียนว่าเสร็จ

### Handoff หลังทุกงาน

**SUB-SKILL ที่ต้องใช้:** หลังบรรทัด ledger ของงาน เขียน `docs/handoff/<หัวข้อ>.md` ตาม `superripple:handoff` หัวข้อ "หลังแต่ละงาน" มันมีเทมเพลต กฎว่างานไหนไม่ต้องเขียน และกฎเพิ่มในไฟล์เดิมหรือเปิดไฟล์ใหม่ เขียนในการเรียกเครื่องมือเดียวกับบรรทัด ledger แล้ว commit แยกหนึ่ง commit (`docs: handoff <หัวข้อ>`)

เมื่อเขียน handoff แล้วจึงรับงานถัดไป

## ปิดแผน

ทำตามลำดับนี้หลังบรรทัด ledger ของงานสุดท้าย:

### 1. เทสต์ทั้งชุดเทียบกับ baseline

รันคำสั่งชุดเดียวกับตอนทำ baseline (build, lint, เทสต์ทั้งหมด) เทสต์ที่ล้มเหลวและไม่อยู่ใน `Baseline failing` คือของเรา แก้ก่อนไปต่อ บันทึก `Final: suite <ผ่าน>/<ทั้งหมด> · build <ผล> (baseline <ผ่าน>/<ทั้งหมด>)`

**ระบบมีหน้าจอ:** เดินเวิร์กโฟลว์หลักทุกข้อใน design หัวข้อ 4.1 ตั้งแต่ต้นจนจบในเบราว์เซอร์กับแอปที่ build แล้ว ด้วย `superripple:webapp-testing` (วิธีเปิดอยู่ใน `superripple:frontend-design`) ตรวจผลที่ผู้ใช้เห็นและ console ไม่มี error ที่พังคือของเรา แก้ก่อนไปต่อ บันทึก `Final: e2e <ผ่าน>/<เวิร์กโฟลว์ทั้งหมด>` เปิดเบราว์เซอร์ไม่ได้ → บันทึก `Final: e2e ยังไม่ยืนยัน: <เหตุผล>`

### 2. ตรวจ security

**SUB-SKILL ที่ต้องใช้:** `superripple:security-audit` แบบ diff review กับทั้ง branch (จาก merge base ถึง HEAD) บันทึกรายงานที่ `docs/security/<topic>-security.md` ข้อค้นพบที่ gate บล็อก แก้ด้วย TDD ก่อนไปขั้น 3 แล้วรันซ้ำ ที่เหลือส่งต่อให้รอบแก้และ handoff ผล `incomplete` ไม่ใช่ผ่าน: ทำตามหัวข้อ "When the diff review is incomplete" ของ skill นั้นก่อน บันทึก `Final: security <verdict> → <พาธรายงาน>`

### 3. Code review ทั้ง branch

รัน `../subagent-driven-development/scripts/review-package PLAN_FILE MERGE_BASE HEAD` ด้วยพาธสัมบูรณ์ จาก working tree ที่คุณลงมืออยู่ (MERGE_BASE = commit ที่ branch เริ่ม เช่น `git merge-base main HEAD`)

**SUB-SKILL ที่ต้องใช้:** `superripple:branch-review` ส่งพาธแพ็กเกจ พาธแผนและ design แบบใน `docs/design/UI/` (ถ้าแตะ UI) ส่วน "จุดที่ต้องรีวิว" (Review Focus) ของแผนตรงตัวถ้ามี (ประเภทอินพุตและโหมดล้มเหลวที่เทสต์ของแผนไม่ครอบคลุม — ผู้รีวิวตรวจแต่ละข้อโดยตั้งใจ) และบรรทัด `Ruling:` ของ ledger เพื่อให้มันชั่งน้ำหนักการตัดสินใจที่คุณทำ นี่คือ context หน้าใหม่ครั้งเดียวที่ทั้งการรันซื้อ ห้ามข้าม และห้ามแทนที่ด้วยการอ่าน diff เอง

**ไม่มีเครื่องมือ subagent:** branch-review บอกวิธีรีวิวเอง ทำเป็นรอบแยก เขียน `Final review: self-review (no subagent tool)` ลง ledger และบอกในข้อความสุดท้าย: การรีวิวตัวเองโดยผู้เขียนอ่อนกว่าผู้รีวิวหน้าใหม่ และ human partner ตัดสินว่าพอไหมก่อน merge

### 4. รอบแก้ครั้งเดียว

คัดแยกข้อค้นพบก่อนลงมือกับข้อใด ป้ายความรุนแรงของผู้รีวิวเป็นคำแนะนำ ด่านเป็นของคุณ รายการ "Declined to judge" ของมันก็เป็นของคุณ: ทุกบรรทัดในนั้นคือ ruling ที่คุณทำและบันทึกใน ledger เหมือนความขัดแย้งของแผน — `Final: Ruling: <พฤติกรรมที่ผู้รีวิวปัดไป> — <สิ่งที่คนทั่วไปที่ใช้ซอฟต์แวร์นี้ได้รับ และทำไมมันยังอยู่ได้หรือทำไมตอนนี้เป็นข้อค้นพบ> — <ถ้าผิดเสียอะไร>` ประเมินระดับใหม่ก่อน ตามผลกระทบ: design ไม่ได้เขียนทุกอินพุตที่จะเจอ และระดับของข้อค้นพบคือสิ่งที่คนทั่วไปที่ใช้ซอฟต์แวร์นี้ได้รับถ้ามันถูกส่งออกไป ไม่ใช่ว่า design ระบุอินพุตที่กระตุ้นหรือไม่ — ผู้รีวิวที่ตั้งข้อค้นพบเป็น Minor เพราะ design เงียบ ได้ประเมิน design ไม่ใช่ผลกระทบ จากนั้น:

- **Critical และ Important** เข้ารอบแก้
- **Minor** ไปที่ ledger เป็น `Final: minor (deferred): <หนึ่งบรรทัด>` และไปที่ข้อความสุดท้ายของคุณใต้ "Deferred minors" Minor ไม่เข้ารอบแก้ และไม่เป็น ruling — ruling คือการตัดสินใจเรื่องความขัดแย้ง ไม่ใช่บันทึกว่าคุณปฏิเสธข้อเสนอขัดเกลา

แก้ข้อค้นพบ Critical และ Important เอง — คุณคือผู้ลงมือที่นี่ — ในรอบเดียว แต่ละการแก้ถูกตรวจด้วย TDD ไม่ใช่ผู้รีวิวคนที่สอง: เขียนเทสต์ที่ทำซ้ำข้อค้นพบ ดูมันล้มเหลว ทำให้มันผ่าน แล้วรันทั้งชุด บันทึกแต่ละอันใน ledger เป็น `Final: fixed <ข้อค้นพบ> — <ชื่อเทสต์> RED→GREEN, suite <N>/<N>` การแก้ที่ไม่มีเทสต์ที่ล้มเหลวก่อนยังไม่ถูกตรวจ ชุดเทสต์ที่ไม่เขียวหลังรอบแก้หมายความว่ารอบยังไม่จบ อย่าส่งรีวิวซ้ำ: มันจะอ่าน diff ที่เทสต์ครอบคลุมตอบ "แก้แล้ว" อยู่แล้วและการรันชุดเทสต์ตอบ "ไม่พังอะไร" อยู่แล้ว

ข้อค้นพบเรื่องหน้าตาล้วนตรวจด้วย build และการเทียบกับแบบแทนเทสต์ ถ้าการแก้แตะ input จากภายนอก สิทธิ์ หรือข้อมูลอ่อนไหว รัน diff review ของ security-audit ซ้ำเฉพาะช่วงที่แก้

ข้อค้นพบที่คุณตัดสินใจไม่แก้คือ ruling — `Final: Ruling: <ข้อค้นพบ> — <ทำไมโค้ดจึงอยู่> — <ถ้าผิดเสียอะไร>` — และไปถึง human partner ในรายการ rulings ไม่มีรอบแก้ที่สอง

## จบงาน

ก่อนลบอะไร รวบรวมทุกบรรทัด ledger ที่มี `Ruling:` ไปไว้ในข้อความสุดท้ายใต้ "Rulings I made" ตามลำดับที่ทำ แต่ละอันพร้อมสิ่งที่เสียถ้าผิด และทุกบรรทัด `minor (deferred)` ใต้ "Deferred minors" ทั้งสองรายการครบถ้วน ข้อความสุดท้ายของคุณคือที่เดียวที่การตัดสินใจที่คุณทำแทน human partner — และข้อค้นพบที่คุณเลือกไม่ลงมือ — ไปถึงพวกเขา

**SUB-SKILL ที่ต้องใช้:** เมื่อรีวิวสุดท้ายสะอาดและการแก้ถูก commit แล้ว เขียนสรุปท้าย `docs/handoff/<topic>-summary.md` ตาม `superripple:handoff` หัวข้อ "สรุปท้าย" และ commit **ก่อน** ลบ workspace เพราะ baseline, rulings และ minor มาจาก ledger

จากนั้นลบไดเรกทอรี workspace ของแผนนี้ — ประวัติ git คือบันทึกตอนนี้ ไดเรกทอรีข้างเคียงเป็นของแผนอื่น ปล่อยไว้

ใช้ superripple:finishing-a-development-branch

## ข้ออ้างที่พบบ่อย

| ข้ออ้าง | ความจริง |
|--------|---------|
| "จำได้ว่างาน N บอกอะไร" | คุณจำสรุป brief มีค่าที่แน่นอน อ่านมัน |
| "โค้ดในแผนถูกแล้ว ข้ามการดูเทสต์ล้มเหลว" | เทสต์ที่ไม่เคยเห็นล้มเหลวพิสูจน์อะไรไม่ได้ มันคือหนึ่งขั้นตอน รันมัน |
| "จะรันชุดเทสต์ทั้งหมดตอนท้ายแทนทุกขั้น" | การรันทุกขั้นคือวิธีรู้ว่าขั้นไหนพัง การรันตอนจบงานคือสัญญา ไม่ใช่ตัวแทน |
| "แผนผิดตรงนี้ ทำสิ่งที่ถูกเลย" | ทำสิ่งที่ถูกและบันทึก ruling การเบี่ยงที่ไม่บันทึกคือการตัดสินใจแบบลับๆ |
| "จะเขียนบรรทัด ledger หลังทำไปสองสามงาน" | การบีบอัดไม่รอเวลาที่สะดวก หนึ่งบรรทัดต่องาน ในข้อความเดียวกับ commit |
| "ขอถามก่อนงานถัดไป" | พวกเขาเลือกทำในนี้เพื่อประหยัด การถามความคืบหน้าเสียเวลาของพวกเขา มีแค่สี่ข้อที่หยุดคุณ |
| "อ่าน diff ตัวเองละเอียดแล้ว ผู้รีวิวสุดท้ายซ้ำซ้อน" | ผู้เขียนเดียวกัน จุดบอดเดียวกัน ผู้รีวิวคือ context หน้าใหม่เดียวที่การรันนี้ซื้อ |
| "เทสต์น่าจะผ่าน การเปลี่ยนเล็กน้อย" | "น่าจะ" ไม่ใช่หลักฐาน สัญญาต้องมีคำสั่งและผลลัพธ์ |
| "Subagent ช้าและแพง ข้ามรีวิวสุดท้ายด้วย" | การทำในนี้ตัดผู้รีวิวต่องานไปแล้ว รีวิวทั้ง branch หนึ่งครั้งคือพื้น ไม่ใช่เพดาน |
| "ผู้รีวิวบอก Minor ก็คือ Minor" | ป้ายนั้นประเมินความเงียบของ design ประเมินสิ่งที่คนได้รับ ประเมินใหม่ แล้วค่อยผ่านด่าน |
| "การแก้ชัดเจน ไม่ต้องมีเทสต์ล้มเหลวก่อน" | เทสต์ที่ล้มเหลวคือหลักฐานเดียวว่าข้อค้นพบเป็นจริงและตอนนี้หายแล้ว ถ้าไม่มีคุณมีแค่ diff กับความหวัง |
| "แก้ Minor ด้วยเลยไหนๆ ก็อยู่แล้ว" | ทุก Minor ที่คุณแก้คือเทสต์ การแก้ และการรันชุดเทสต์ที่ partner ไม่ได้ขอ บันทึกใน ledger ให้ partner ตัดสิน |

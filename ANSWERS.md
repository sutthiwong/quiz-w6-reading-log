# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: สุทธิวงค์ ทิพย์มาก
รหัสนักศึกษา: 67122663
ค่าของฉัน (จาก lib/config.dart): minTitle = 3 · maxPages = 400

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (`lib/validators.dart:4-11`):
  ```dart
  String? validateTitle(String? v) {
    final trimmed = v?.trim() ?? '';
    if (trimmed.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
    if (trimmed.length < minTitle) {
      return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
    }
    return null;
  }
input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ "กข" ข้อความ error ที่ขึ้น: ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร  → screenshots/s2_error.png
input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ "  กขค  "
ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เพราะเรียก .trim() ก่อนตรวจสอบ .isEmpty และ .length < minTitle จึงตัดช่องว่างหัวท้ายออกก่อนนับความยาวจริง

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:38-40` (`setState(() { book.finished = true; });`)
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: เมื่อกด "อ่านจบแล้ว" แล้วกลับมาที่หน้าแรก ตัวเลข `อ่านจบ ... เล่ม` ขีดฆ่าชื่อหนังสือ และไอคอนเช็กยังไม่เปลี่ยนทันทีบนหน้าจอ (จนกว่าจะเกิด rebuild จากเหตุการณ์อื่น) เพราะการแก้ค่าตรง ๆ ไม่ได้แจ้ง Flutter ว่า state เปลี่ยนจึงไม่เรียก `build()` ใหม่
- (ใส่ setState กลับคืนก่อนส่ง)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (`lib/screens/home_screen.dart:22-30`):
  ```dart
  final Book? newBook = await Navigator.push<Book>(
    context,
    MaterialPageRoute(builder: (_) => const AddScreen()),
  );
  if (!mounted || newBook == null) return;
  setState(() {
    _books.add(newBook);
  });
ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ได้ null และถูกดักออกที่ lib/screens/home_screen.dart:26 (if (!mounted || newBook == null) return;)
ทำไมต้องตรวจ mounted หลัง await: เพราะระหว่างรอ Navigator.push ผู้ใช้อาจออกจากหน้าหรือ State ถูก dispose ไปแล้ว การเรียก setState บน State ที่ไม่อยู่ใน widget tree จะทำให้เกิด error หรือพฤติกรรมผิดพลาด
## A4 · ข้อมูลระหว่างหน้า (Q2)
Home ส่งอะไรให้ DetailScreen และส่งทางไหน (lib/screens/home_screen.dart:32-36, lib/screens/detail_screen.dart:6-8): ส่งออบเจกต์ Book (book) ผ่าน constructor parameter DetailScreen(book: book) ใน MaterialPageRoute
DetailScreen ส่งอะไรกลับ (lib/screens/detail_screen.dart:27-32): ส่งค่า bool (true) กลับทาง Navigator.pop(context, true) เมื่อกดปุ่ม "อ่านจบแล้ว"
list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: อยู่ที่ _HomeScreenState._books (lib/screens/home_screen.dart:17) เพราะเป็นแหล่งข้อมูลหลักของหน้าแรกและตัวนับจำนวนเล่มที่อ่านจบ ส่วน AddScreen มีหน้าที่แค่รับฟอร์มและคืน Book กลับไป
controller ถูก dispose ที่ไหน (lib/screens/add_screen.dart:16-21): ในเมธอด dispose() ของ _AddScreenState (_titleController.dispose() และ _pagesController.dispose())
## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้ Gemini ช่วยตรวจจุดแก้ใน lib/ ใส่คอมเมนต์ชื่อจริง และร่างคำตอบใน ANSWERS.md
ตรวจหรือแก้อะไรเองหลังได้คำตอบ: ตรวจเลขบรรทัดจริงในไฟล์ lib/ เทียบกับโค้ดที่รัน แคปภาพ 4 รูป (s1_empty.png, s2_error.png, s3_list.png, s4_done.png) และตรวจคำตอบให้ตรงกับผลลัพธ์บน Chrome
import 'config.dart';

// สุทธิวงค์ ทิพย์มาก
String? validateTitle(String? v) {
  final trimmed = v?.trim() ?? '';
  if (trimmed.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (trimmed.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}

String? validatePages(String? v) {
  final trimmed = v?.trim() ?? '';
  final pages = int.tryParse(trimmed);
  if (pages == null) return 'กรุณากรอกจำนวนหน้าเป็นตัวเลข';
  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}

String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';

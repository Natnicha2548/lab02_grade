// Lab L2 · grade logic. Pure Dart: no widgets, so it is easy to trace and
// to unit-test (test/grade_test.dart).
//
// The bodies below are placeholders so that the project and the tests
// compile. Replace them as the lab slides say.

// TODO(Step 1): Write gradeFor() with the COE67-332 grading scale:
//   A 80–100 · B+ 75–<80 · B 70–<75 · C+ 65–<70 · C 60–<65 ·
//   D+ 55–<60 · D 50–<55 · F below 50
// 1. If score < 0 or score > 100: throw RangeError.range(score, 0, 100, 'score');
// 2. Then one `if (score >= …) return '…';` per band, from A down to D.
// 3. Last line: return 'F';
// Then delete the `skip:` of the gradeFor group in test/grade_test.dart.
String gradeFor(double score) {
  // เปลี่ยนจาก return '?' (placeholder): ดักคะแนนที่อยู่นอกช่วง 0–100 ก่อน เพื่อไม่ให้ประเมินเกรดผิดช่วง
  if (score < 0 || score > 100) {
    throw RangeError.range(score, 0, 100, 'score');
  }
  // เปลี่ยนใหม่: เรียงเงื่อนไขจากคะแนนสูง (A) ลงมาหาต่ำ (D) เพราะ if แรกที่จริงจะ return ทันที
  if (score >= 80) return 'A';
  if (score >= 75) return 'B+';
  if (score >= 70) return 'B';
  if (score >= 65) return 'C+';
  if (score >= 60) return 'C';
  if (score >= 55) return 'D+';
  if (score >= 50) return 'D';
  // เปลี่ยนใหม่: คะแนนที่ผ่านเงื่อนไขด้านบนมาแล้วแสดงว่าต่ำกว่า 50 จึงคืน 'F'
  return 'F';
}

/// One student's result. The fields and the constructor are given.
class Student {
  const Student({required this.name, required this.score, this.nickname});

  final String name;
  final double score;

  /// Optional: may be null.
  final String? nickname;

  // TODO(Step 2): return the nickname, or the name when nickname is null.
  // One expression with ?? (no if needed).
  // เปลี่ยนจาก => name: ใช้ ?? เพื่อคืน nickname ก่อน แต่ถ้า nickname เป็น null จะ fallback ไปใช้ name แทน
  String get displayName => nickname ?? name;

  // TODO(Step 2): return gradeFor(score).
  // เปลี่ยนจาก => '?': เรียก gradeFor(score) เพื่อแปลงคะแนนของนักเรียนเป็นเกรดตามเกณฑ์รายวิชา
  String get grade => gradeFor(score);
}

// TODO(Step 2): return the mean score of [students]; 0 for an empty list.
// Use a for-in loop to add up s.score, then divide by students.length.
// Then delete the `skip:` of the Student group in test/grade_test.dart.
double average(List<Student> students) {
  // เปลี่ยนจาก return 0: ป้องกันการหารด้วยศูนย์ (NaN/Infinity) เมื่อ list ว่างเปล่า
  if (students.isEmpty) return 0;
  // เพิ่มตัวแปรสะสมผลรวมคะแนนแบบ double
  var total = 0.0;
  // เพิ่ม for-in loop: วนอ่านนักเรียนทีละคนแล้วบวกคะแนนสะสมเข้า total
  for (final s in students) {
    total += s.score;
  }
  // เปลี่ยนการคืนค่า: หารผลรวมด้วยจำนวนนักเรียนทั้งหมดเพื่อให้ได้ค่าเฉลี่ย
  return total / students.length;
}
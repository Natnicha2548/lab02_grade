// Lab L2 · result cards that fit portrait and landscape.
//
// Target widget tree (Steps 3–5):
//   GradePage > Scaffold
//     AppBar > Text('Lab L2 · <your student ID>')
//     Padding(16) > Column
//       Text('Average: …'), SizedBox(height: 16),
//       Expanded > LayoutBuilder > (width > 600 ? Row : Column) of ResultCard
import 'package:flutter/material.dart';

import 'grade.dart';

void main() => runApp(const GradeApp());

class GradeApp extends StatelessWidget {
  const GradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Lab L2', home: GradePage());
  }
}

/// Made-up data (given). The long name checks that text wraps.
const students = <Student>[
  Student(name: 'Nok Srisuk', score: 85),
  Student(name: 'Somchai Jaidee', nickname: 'Chai', score: 79.5),
  Student(name: 'Supitcha Wongsawat-Rattanaporn Na Ayutthaya', score: 49.5),
];

class GradePage extends StatelessWidget {
  const GradePage({super.key, this.items = students});

  final List<Student> items;

  static const double breakpoint = 600;

  @override
  Widget build(BuildContext context) {
    // TODO(Step 3): Change the title to 'Lab L2 · ' + your student ID.
    // Replace the body with Padding(16) > Column:
    //   Text('Average: ${avg.toStringAsFixed(1)} · ${gradeFor(avg)}')
    //   SizedBox(height: 16)
    //   one ResultCard(student: s) for each student in items
    // (final avg = average(items); goes above `return`.)
    // TODO(Step 5): Wrap the cards in Expanded > LayoutBuilder:
    //   box.maxWidth > breakpoint → Row of Expanded(child: card),
    //   otherwise Column of cards. Then delete the `skip:` in
    //   test/grade_page_test.dart.

    // เปลี่ยนใหม่ (Step 3): คำนวณคะแนนเฉลี่ยของรายการนักเรียนก่อนสร้าง widget
    final avg = average(items);

    return Scaffold(
      // เปลี่ยนจาก 'Lab L2 · [ID]': ใส่รหัสนักศึกษาจริงลงในหัวข้อ AppBar
      appBar: AppBar(title: const Text('Lab L2 · ใส่รหัสนักศึกษา')),
      // เปลี่ยนจาก Center('TODO: Steps 3–5'): ใส่ Padding 16 รอบเนื้อหาหลัก
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // เพิ่มใหม่ (Step 3): แสดงค่าเฉลี่ยทศนิยม 1 ตำแหน่ง และเกรดที่ได้จากค่าเฉลี่ยนั้น
            Text('Average: ${avg.toStringAsFixed(1)} · ${gradeFor(avg)}'),
            const SizedBox(height: 16),
            // เพิ่มใหม่ (Step 5): ใช้ Expanded เพื่อจำกัดความสูงที่เหลือให้ LayoutBuilder
            // และใช้ LayoutBuilder อ่านความกว้างจริงของพื้นที่ (box.maxWidth) เพื่อสลับ Row/Column
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  // สร้างลิสต์การ์ดจาก items ทั้งหมด (แทนการวาง ResultCard ตรง ๆ ในขั้นที่ 3)
                  final cards = [
                    for (final s in items) ResultCard(student: s),
                  ];
                  // ถ้าพื้นที่กว้างกว่า breakpoint (600) ให้จัดเรียงเป็นแนวนอน (Row)
                  // และห่อแต่ละการ์ดด้วย Expanded เพื่อแบ่งความกว้างให้พอดีหน้าจอ
                  if (box.maxWidth > breakpoint) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final c in cards) Expanded(child: c),
                      ],
                    );
                  }
                  // ถ้าพื้นที่แคบกว่าหรือเท่ากับ breakpoint ให้เรียงลงมาในแนวตั้ง (Column)
                  return Column(children: cards);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One result card.
class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    // TODO(Step 4): Card > Padding(16) > Row:
    //   CircleAvatar(child: Text(student.grade)),
    //   SizedBox(width: 16),
    //   Expanded > Column(crossAxisAlignment: start):
    //     Text(student.displayName), Text('Score: ${student.score.toStringAsFixed(1)}')
    // Try it once WITHOUT Expanded on the long name: you will see the
    // yellow-black overflow stripes. Then put Expanded back.

    // เปลี่ยนจาก Card(child: Text(student.name)): จัด layout การ์ดเป็น Card > Padding(16) > Row
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // เพิ่มใหม่: วงกลมแสดงเกรดของนักเรียนแต่ละคน
            CircleAvatar(child: Text(student.grade)),
            // เพิ่มใหม่: เว้นระยะห่างแนวนอน 16px ระหว่างวงกลมเกรดกับข้อความ
            const SizedBox(width: 16),
            // เพิ่มใหม่: ห่อ Column ด้วย Expanded เพื่อให้ข้อความชื่อยาวรู้ขอบเขตความกว้างที่เหลือ
            // และยอมให้ขึ้นบรรทัดใหม่ได้โดยไม่เกิดแถบเหลืองดำ overflow ใน Row
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ใช้ displayName (nickname ถ้ามี หรือ name ถ้า nickname เป็น null)
                  Text(student.displayName),
                  // แสดงคะแนนทศนิยม 1 ตำแหน่ง
                  Text('Score: ${student.score.toStringAsFixed(1)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
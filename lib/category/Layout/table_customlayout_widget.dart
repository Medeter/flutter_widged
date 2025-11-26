import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Table และแนวคิด CustomMultiChildLayout (ตัวอย่างเรียบง่าย)
class TableCustomLayoutWidgetExample extends StatelessWidget {
  const TableCustomLayoutWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Table: สร้างตารางด้วย Table widget'),
        const SizedBox(height: 8),
        Card(
          child: Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            children: const [
              TableRow(children: [Padding(padding: EdgeInsets.all(8), child: Text('R1C1')), Padding(padding: EdgeInsets.all(8), child: Text('R1C2'))]),
              TableRow(children: [Padding(padding: EdgeInsets.all(8), child: Text('R2C1')), Padding(padding: EdgeInsets.all(8), child: Text('R2C2'))]),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text('CustomMultiChildLayout: ใช้เมื่อต้องการควบคุมตำแหน่งลูกอย่างละเอียด (ตัวอย่าง: ไม่มีการใช้งานเชิงลึกที่นี่)'),
      ],
    );
  }
}

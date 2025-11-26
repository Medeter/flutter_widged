import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Chip / InputChip
class ChipWidgetExample extends StatelessWidget {
  const ChipWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Chip / InputChip: ใช้แสดงข้อมูลสั้น ๆ'),
      const SizedBox(height: 8),
      Wrap(spacing: 8, children: const [
        Chip(label: Text('Tag 1')),
        Chip(label: Text('Tag 2')),
        InputChip(label: Text('Removable'), onDeleted: null),
      ]),
    ]);
  }
}

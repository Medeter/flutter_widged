import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Draggable
class DraggableWidgetExample extends StatelessWidget {
  const DraggableWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Draggable: ลากวิดเจ็ตไปวางที่อื่น'),
      const SizedBox(height: 8),
      Row(children: [
        Draggable<int>(
          data: 1,
          feedback: Material(child: Container(width: 60, height: 60, color: Colors.red, child: const Center(child: Text('1')))),
          childWhenDragging: Container(width: 60, height: 60, color: Colors.grey, child: const Center(child: Text('...'))),
          child: Container(width: 60, height: 60, color: Colors.redAccent, child: const Center(child: Text('1'))),
        ),
        const SizedBox(width: 12),
        const Text('ลากกล่องสีแดงไปยังเป้าหมาย'),
      ]),
    ]);
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่าง DragTargets และ LongPressDraggable
class DragTargetsWidgetExample extends StatefulWidget {
  const DragTargetsWidgetExample({super.key});

  @override
  State<DragTargetsWidgetExample> createState() => _DragTargetsWidgetExampleState();
}

class _DragTargetsWidgetExampleState extends State<DragTargetsWidgetExample> {
  String _dropped = 'ยังไม่มีการวาง';

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('DragTarget / LongPressDraggable: วางเป้าหมายและลากโดยกดค้าง'),
      const SizedBox(height: 8),
      Row(children: [
        LongPressDraggable<int>(
          data: 42,
          feedback: Material(child: Container(width: 60, height: 60, color: Colors.green, child: const Center(child: Text('42')))),
          child: Container(width: 60, height: 60, color: Colors.greenAccent, child: const Center(child: Text('42'))),
        ),
        const SizedBox(width: 20),
        DragTarget<int>(
          onAccept: (v) => setState(() => _dropped = 'รับค่า $v'),
          builder: (context, candidateData, rejectedData) => Container(width: 140, height: 80, color: Colors.grey.shade200, child: Center(child: Text(_dropped))),
        ),
      ]),
    ]);
  }
}

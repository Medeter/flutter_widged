import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ LayoutBuilder เพื่อปรับ UI ตามพื้นที่ที่มี
class LayoutBuilderWidgetExample extends StatelessWidget {
  const LayoutBuilderWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('LayoutBuilder: ปรับ UI ตามพื้นที่ (constraints)'),
      const SizedBox(height: 8),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 300) {
              return Row(children: const [Expanded(child: Text('พื้นที่กว้าง: แสดงเป็นแถว')), SizedBox(width: 8), Icon(Icons.expand)]);
            }
            return Column(children: const [Text('พื้นที่แคบ: แสดงเป็นคอลัมน์'), SizedBox(height: 8), Icon(Icons.view_agenda)]);
          }),
        ),
      ),
    ]);
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Wrap / Flow (ขึ้นบรรทัดใหม่เมื่อพื้นที่เต็ม)
class WrapFlowWidgetExample extends StatelessWidget {
  const WrapFlowWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Wrap: ขึ้นบรรทัดใหม่เมื่อพื้นที่ไม่พอ'),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(10, (i) => Chip(label: Text('Item ${i + 1}'))),
            ),
          ),
        ),
      ],
    );
  }
}

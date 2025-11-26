import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Padding และ margin (ผ่าน Container)
class PaddingMarginWidgetExample extends StatelessWidget {
  const PaddingMarginWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Padding: กำหนดพื้นที่ภายใน'),
        const SizedBox(height: 8),
        Card(child: Padding(padding: const EdgeInsets.all(16), child: const Text('มี padding รอบข้อความ'))),
        const SizedBox(height: 12),
        const Text('Margin: กำหนดช่องว่างภายนอก (ผ่าน Container.margin)'),
        const SizedBox(height: 8),
        Container(margin: const EdgeInsets.symmetric(vertical: 8), padding: const EdgeInsets.all(12), color: Colors.grey.shade100, child: const Text('มี margin รอบ Container')),
      ],
    );
  }
}

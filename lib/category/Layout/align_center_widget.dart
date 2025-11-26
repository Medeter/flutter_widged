import 'package:flutter/material.dart';

/// ตัวอย่างการจัดตำแหน่งด้วย Align และ Center
class AlignCenterWidgetExample extends StatelessWidget {
  const AlignCenterWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Center: จัดวิดเจ็ตให้อยู่ตรงกลาง'),
        const SizedBox(height: 8),
        Card(child: SizedBox(height: 80, child: Center(child: const Text('Centered')))),
        const SizedBox(height: 12),
        const Text('Align: จัดตำแหน่งแบบกำหนดค่า'),
        const SizedBox(height: 8),
        Card(
          child: SizedBox(
            height: 80,
            child: Align(alignment: Alignment.topRight, child: Container(padding: const EdgeInsets.all(6), color: Colors.greenAccent, child: const Text('Top Right'))),
          ),
        ),
      ],
    );
  }
}

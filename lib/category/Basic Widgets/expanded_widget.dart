import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Expanded
/// Expanded เป็น widget ที่ใช้ภายใน Row, Column, หรือ Flex
/// เพื่อให้ child ของมันขยายเต็มพื้นที่ที่เหลืออยู่
class ExpandedWidget extends StatelessWidget {
  const ExpandedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ตัวอย่างการใช้ Expanded ใน Row'),
        const SizedBox(height: 8),
        const Text(
            'Container สีฟ้าจะขยายเพื่อเติมพื้นที่ว่างทั้งหมดใน Row'),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              color: Colors.red.shade100,
              padding: const EdgeInsets.all(16),
              child: const Text('Fixed'),
            ),
            Expanded(
              child: Container(
                color: Colors.blue.shade100,
                padding: const EdgeInsets.all(16),
                child: const Text('Expanded'),
              ),
            ),
            Container(
              color: Colors.green.shade100,
              padding: const EdgeInsets.all(16),
              child: const Text('Fixed'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text('ตัวอย่างการใช้ Expanded ที่มี flex factor'),
        const SizedBox(height: 8),
        const Text(
            'Container สีเหลืองจะขยายใหญ่เป็น 2 เท่าของสีม่วง'),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                color: Colors.yellow.shade200,
                padding: const EdgeInsets.all(16),
                child: const Text('flex: 2'),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.purple.shade200,
                padding: const EdgeInsets.all(16),
                child: const Text('flex: 1'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

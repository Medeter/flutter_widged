import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Card
class CardWidgetExample extends StatelessWidget {
  const CardWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Card: การ์ดสำหรับแสดงเนื้อหา'),
        const SizedBox(height: 8),
        Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('Title', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('รายละเอียดตัวอย่างภายในการ์ด'),
            ]),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Divider และ VerticalDivider
class BasicDividerWidget extends StatelessWidget {
  const BasicDividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('เส้นคั่นแนวนอน'),
        const Divider(),
        const SizedBox(height: 12),
        const Text('เส้นคั่นหนาและมีระยะขอบ'),
        const Divider(thickness: 4, color: Colors.green, indent: 20, endIndent: 20),
        const SizedBox(height: 12),
        const Text('Vertical Divider ภายใน Row'),
        SizedBox(
          height: 80,
          child: Row(
            children: const [
              Expanded(child: Center(child: Text('ซ้าย'))),
              VerticalDivider(width: 20, thickness: 2, color: Colors.grey),
              Expanded(child: Center(child: Text('ขวา'))),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text('VerticalDivider ที่ปรับสีและความกว้าง'),
        SizedBox(
          height: 60,
          child: Row(
            children: const [
              Expanded(child: Center(child: Text('A'))),
              VerticalDivider(width: 40, thickness: 6, color: Colors.blue),
              Expanded(child: Center(child: Text('B'))),
            ],
          ),
        ),
      ],
    );
  }
}

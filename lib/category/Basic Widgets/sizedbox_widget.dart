import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ SizedBox
class BasicSizedBoxWidget extends StatelessWidget {
  const BasicSizedBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ใช้ SizedBox สำหรับเว้นช่องว่างและกำหนดขนาด'),
        const SizedBox(height: 8),
        Row(
          children: const [
            ColoredBox(color: Colors.red, child: SizedBox(width: 50, height: 50)),
            SizedBox(width: 12),
            SizedBox(width: 80, height: 50, child: ColoredBox(color: Colors.green)),
          ],
        ),
        const SizedBox(height: 12),
        const Text('ตัวอย่าง SizedBox.expand / SizedBox.shrink:'),
        const SizedBox(height: 8),
        SizedBox(
          height: 60,
          child: Row(
            children: const [
              Expanded(child: ColoredBox(color: Colors.orange, child: SizedBox.shrink())),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text('ใช้ SizedBox จำกัดขนาดลูกด้วยข้อจำกัด (constraints):'),
        const SizedBox(height: 8),
        SizedBox(
          width: 120,
          child: Container(color: Colors.teal, height: 40, child: const Center(child: Text('ความกว้างจำกัด'))),
        ),
      ],
    );
  }
}

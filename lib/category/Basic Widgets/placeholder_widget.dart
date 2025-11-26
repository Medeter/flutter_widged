import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Placeholder
class BasicPlaceholderWidget extends StatelessWidget {
  const BasicPlaceholderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('ตัวอย่าง Placeholder'),
        SizedBox(height: 8),
        SizedBox(height: 120, child: Placeholder()),
        SizedBox(height: 12),
        Text('ใช้ Placeholder เพื่อระบุส่วนที่ยังไม่ถูกพัฒนา หรือระหว่างการโหลด'),
        SizedBox(height: 12),
        Text('Placeholder ที่กำหนดสีและความหนาเส้น:'),
        SizedBox(height: 8),
        SizedBox(height: 80, child: Placeholder(color: Colors.red, strokeWidth: 4.0)),
      ],
    );
  }
}

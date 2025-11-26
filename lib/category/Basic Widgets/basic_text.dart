import 'package:flutter/material.dart';

/// ตัวอย่างข้อความพื้นฐาน (Basic Text)
class BasicTextWidget extends StatelessWidget {
  const BasicTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ตัวอย่างข้อความแบบง่าย'),
        const SizedBox(height: 8),

        // Styled text
        const Text(
          'ตัวอย่างข้อความที่จัดรูปแบบ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
        ),
        const SizedBox(height: 8),

        // Text alignment and overflow
        const SizedBox(
          width: 200,
          child: Text(
            'นี่คือบรรทัดยาวที่จะล้นและอาจถูกตัดหรือแสดงจุดไข่ปลา (...) ขึ้นอยู่กับการตั้งค่า',
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
        const SizedBox(height: 8),

        // Selectable text and scaled text
        const SelectableText('SelectableText: กดค้างเพื่อคัดลอกข้อความนี้'),
        const SizedBox(height: 8),
        Text('ข้อความขยาย (2x)', textScaleFactor: 2.0),
      ],
    );
  }
}

import 'package:flutter/material.dart';

class SelectableTextWidget extends StatelessWidget {
  const SelectableTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('SelectableText ตัวอย่าง'),
          SizedBox(height: 8),
          SelectableText('ข้อความที่สามารถเลือกและคัดลอกได้ — ลองลากเพื่อเลือก'),
          SizedBox(height: 12),
          Text('SelectableText.rich (ตัวอย่างหลายรูปแบบ)'),
          SizedBox(height: 8),
          SelectableText.rich(TextSpan(children: [TextSpan(text: 'ส่วนปกติ '), TextSpan(text: 'ส่วนหนา', style: TextStyle(fontWeight: FontWeight.bold))])),
        ],
      ),
    );
  }
}

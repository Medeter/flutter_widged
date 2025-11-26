import 'package:flutter/material.dart';

/// ตัวอย่าง RichText (แสดงสไตล์หลายแบบในย่อเดียว)
class BasicRichTextWidget extends StatelessWidget {
  const BasicRichTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 16, color: Colors.black87),
            children: [
              const TextSpan(text: 'นี่คือ '),
              TextSpan(text: 'RichText', style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.bold)),
              const TextSpan(text: ' ที่รวมทั้ง '),
              TextSpan(text: 'bold', style: TextStyle(fontWeight: FontWeight.bold)),
              const TextSpan(text: ', '),
              TextSpan(text: 'italic', style: TextStyle(fontStyle: FontStyle.italic)),
              const TextSpan(text: ' และสีต่าง ๆ.'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // RichText with WidgetSpan (icon inline)
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 16, color: Colors.black87),
            children: [
              const TextSpan(text: 'Inline icon: '),
              WidgetSpan(child: Icon(Icons.star, size: 18, color: Colors.amber)),
              const TextSpan(text: ' star'),
            ],
          ),
        ),
      ],
    );
  }
}

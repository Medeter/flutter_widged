import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ TextButton (ปุ่มข้อความ)
class TextButtonWidgetExample extends StatelessWidget {
  const TextButtonWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('TextButton: ปุ่มข้อความ'),
      const SizedBox(height: 8),
      TextButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('กด TextButton'))), child: const Text('กดที่นี่')),
    ]);
  }
}

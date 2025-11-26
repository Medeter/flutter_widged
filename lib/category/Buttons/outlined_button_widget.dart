import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ OutlinedButton (ปุ่มกรอบ)
class OutlinedButtonWidgetExample extends StatelessWidget {
  const OutlinedButtonWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('OutlinedButton: ปุ่มกรอบ (Outline)'),
      const SizedBox(height: 8),
      OutlinedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('กด OutlinedButton'))), child: const Text('กรอบ')),
    ]);
  }
}

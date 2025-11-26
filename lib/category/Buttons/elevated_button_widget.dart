import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ ElevatedButton (ปุ่มนูน)
class ElevatedButtonWidgetExample extends StatelessWidget {
  const ElevatedButtonWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('ElevatedButton: ปุ่มนูน'),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('กด ElevatedButton'))),
        child: const Text('กดฉัน'),
      ),
      const SizedBox(height: 8),
      ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.save), label: const Text('บันทึก')),
    ]);
  }
}

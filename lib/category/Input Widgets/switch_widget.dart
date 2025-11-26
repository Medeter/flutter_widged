import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Switch (เปิด/ปิด)
class SwitchWidgetExample extends StatefulWidget {
  const SwitchWidgetExample({super.key});

  @override
  State<SwitchWidgetExample> createState() => _SwitchWidgetExampleState();
}

class _SwitchWidgetExampleState extends State<SwitchWidgetExample> {
  bool _on = false;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Switch: ปุ่มสลับ เปิด/ปิด'),
      const SizedBox(height: 8),
      Row(children: [
        Switch(value: _on, onChanged: (v) => setState(() => _on = v)),
        Text(_on ? 'เปิด' : 'ปิด'),
      ]),
    ]);
  }
}

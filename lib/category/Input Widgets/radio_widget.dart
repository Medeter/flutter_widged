import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Radio
class RadioWidgetExample extends StatefulWidget {
  const RadioWidgetExample({super.key});

  @override
  State<RadioWidgetExample> createState() => _RadioWidgetExampleState();
}

class _RadioWidgetExampleState extends State<RadioWidgetExample> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Radio: ปุ่มเลือกหนึ่งค่า'),
      const SizedBox(height: 8),
      Row(children: [
        Radio<int>(value: 0, groupValue: _selected, onChanged: (v) => setState(() => _selected = v ?? 0)),
        const Text('ตัวเลือก 1'),
        Radio<int>(value: 1, groupValue: _selected, onChanged: (v) => setState(() => _selected = v ?? 0)),
        const Text('ตัวเลือก 2'),
      ]),
      const SizedBox(height: 8),
      Text('ค่าที่เลือก: $_selected'),
    ]);
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Checkbox
class CheckboxWidgetExample extends StatefulWidget {
  const CheckboxWidgetExample({super.key});

  @override
  State<CheckboxWidgetExample> createState() => _CheckboxWidgetExampleState();
}

class _CheckboxWidgetExampleState extends State<CheckboxWidgetExample> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Checkbox: กล่องเลือก'),
      const SizedBox(height: 8),
      Row(children: [
        Checkbox(value: _checked, onChanged: (v) => setState(() => _checked = v ?? false)),
        Text(_checked ? 'เลือกแล้ว' : 'ยังไม่เลือก'),
      ]),
    ]);
  }
}

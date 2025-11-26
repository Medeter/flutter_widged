import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ DropdownButton
class DropdownWidgetExample extends StatefulWidget {
  const DropdownWidgetExample({super.key});

  @override
  State<DropdownWidgetExample> createState() => _DropdownWidgetExampleState();
}

class _DropdownWidgetExampleState extends State<DropdownWidgetExample> {
  String _value = 'One';

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('DropdownButton: เมนูแบบ dropdown'),
      const SizedBox(height: 8),
      DropdownButton<String>(
        value: _value,
        items: const [
          DropdownMenuItem(value: 'One', child: Text('One')),
          DropdownMenuItem(value: 'Two', child: Text('Two')),
          DropdownMenuItem(value: 'Three', child: Text('Three')),
        ],
        onChanged: (v) => setState(() => _value = v ?? _value),
      ),
      const SizedBox(height: 8),
      Text('ค่าที่เลือก: ' + _value),
    ]);
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Slider / RangeSlider
class SliderWidgetExample extends StatefulWidget {
  const SliderWidgetExample({super.key});

  @override
  State<SliderWidgetExample> createState() => _SliderWidgetExampleState();
}

class _SliderWidgetExampleState extends State<SliderWidgetExample> {
  double _value = 20;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Slider: แถบเลื่อนค่า'),
      const SizedBox(height: 8),
      Slider(value: _value, min: 0, max: 100, divisions: 10, label: _value.round().toString(), onChanged: (v) => setState(() => _value = v)),
      Text('ค่าปัจจุบัน: ${_value.toStringAsFixed(0)}'),
    ]);
  }
}

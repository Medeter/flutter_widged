import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ ProgressIndicator (Circular / Linear)
class ProgressIndicatorWidgetExample extends StatelessWidget {
  const ProgressIndicatorWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('ProgressIndicator: แสดงสถานะโหลด (Circular / Linear)'),
      const SizedBox(height: 8),
      const Row(children: [
        CircularProgressIndicator(),
        SizedBox(width: 12),
        Expanded(child: LinearProgressIndicator()),
      ]),
    ]);
  }
}

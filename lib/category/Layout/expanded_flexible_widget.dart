import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Expanded และ Flexible
class ExpandedFlexibleWidgetExample extends StatelessWidget {
  const ExpandedFlexibleWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Expanded/Flexible: ขยายตามพื้นที่ที่เหลือ'),
        const SizedBox(height: 8),
        Card(
          child: SizedBox(
            height: 80,
            child: Row(
              children: [
                Expanded(child: Container(color: Colors.orange, child: const Center(child: Text('Expanded 1')))),
                Flexible(flex: 1, child: Container(color: Colors.teal, child: const Center(child: Text('Flexible')))),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

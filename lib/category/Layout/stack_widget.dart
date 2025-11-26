import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Stack (การซ้อนวิดเจ็ต)
class StackWidgetExample extends StatelessWidget {
  const StackWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Stack: ซ้อนวิดเจ็ตและใช้ Positioned'),
        const SizedBox(height: 8),
        SizedBox(
          height: 160,
          child: Card(
            child: Stack(
              children: [
                Container(color: Colors.blue.shade50),
                const Positioned(left: 8, top: 8, child: Icon(Icons.location_on, color: Colors.red)),
                Positioned(right: 8, bottom: 8, child: Container(padding: const EdgeInsets.all(6), color: Colors.white70, child: const Text('Overlay'))),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

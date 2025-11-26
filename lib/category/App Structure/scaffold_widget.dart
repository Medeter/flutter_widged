import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ `Scaffold` และการรองรับแนวนอน/แนวตั้ง
class ScaffoldWidgetExample extends StatelessWidget {
  const ScaffoldWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('โครงสร้างพื้นฐานของแอปฯ (Scaffold) และการตอบสนองต่อแนวนอน/แนวตั้ง'),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('ตัวอย่าง: Header + Body + FloatingActionButton'),
                SizedBox(height: 8),
                SizedBox(height: 8),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        OrientationBuilder(builder: (context, orientation) {
          return Text('หน้าจออยู่ในโหมด: ${orientation == Orientation.portrait ? 'แนวตั้ง' : 'แนวนอน'}');
        }),
      ],
    );
  }
}

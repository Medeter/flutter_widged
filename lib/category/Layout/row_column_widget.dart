import 'package:flutter/material.dart';

/// ตัวอย่างการใช้งาน Row และ Column (จัดแนวนอน/แนวตั้ง)
class RowColumnWidgetExample extends StatelessWidget {
  const RowColumnWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Row: จัดวิดเจ็ตในแนวนอน'),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.favorite, color: Colors.pink),
                Icon(Icons.home, color: Colors.blue),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text('Column: จัดวิดเจ็ตในแนวตั้ง'),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Item A'),
                SizedBox(height: 6),
                Text('Item B'),
                SizedBox(height: 6),
                Text('Item C'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

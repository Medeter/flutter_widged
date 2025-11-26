import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Row Widget สำหรับจัดวาง Widget ในแนวนอน
class RowWidget extends StatelessWidget {
  const RowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Row พื้นฐาน:'),
        const SizedBox(height: 8),
        const Row(
          children: [
            Icon(Icons.star, color: Colors.amber),
            SizedBox(width: 8),
            Text('Widget 1'),
            SizedBox(width: 8),
            Icon(Icons.star, color: Colors.amber),
            SizedBox(width: 8),
            Text('Widget 2'),
          ],
        ),
        const SizedBox(height: 16),
        const Text('Row ที่มีการจัดตำแหน่ง (MainAxisAlignment):'),
        const SizedBox(height: 8),
        const Text('spaceEvenly:'),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.cake),
            Icon(Icons.ac_unit),
            Icon(Icons.favorite),
          ],
        ),
        const SizedBox(height: 8),
        const Text('spaceBetween:'),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.cake),
            Icon(Icons.ac_unit),
            Icon(Icons.favorite),
          ],
        ),
        const SizedBox(height: 8),
        const Text('center:'),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cake),
            SizedBox(width: 10),
            Icon(Icons.ac_unit),
            SizedBox(width: 10),
            Icon(Icons.favorite),
          ],
        ),
      ],
    );
  }
}

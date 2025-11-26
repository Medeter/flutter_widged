import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Column Widget สำหรับจัดวาง Widget ในแนวตั้ง
class ColumnWidget extends StatelessWidget {
  const ColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Column พื้นฐาน:'),
        const SizedBox(height: 8),
        Container(
          color: Colors.grey.shade200,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min, // ให้ Column มีขนาดเท่าที่จำเป็น
            children: [
              Text('Item 1'),
              SizedBox(height: 8),
              Text('Item 2'),
              SizedBox(height: 8),
              Text('Item 3'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Column ที่มีการจัดตำแหน่ง (CrossAxisAlignment):'),
        const SizedBox(height: 8),
        const Text('crossAxisAlignment: CrossAxisAlignment.center'),
        Container(
          color: Colors.grey.shade200,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud, size: 30),
              SizedBox(height: 8),
              Text('Center Aligned'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text('crossAxisAlignment: CrossAxisAlignment.end'),
        Container(
          color: Colors.grey.shade200,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud, size: 30),
              SizedBox(height: 8),
              Text('End Aligned'),
            ],
          ),
        ),
      ],
    );
  }
}

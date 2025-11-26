import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Container (padding, margin, border, decoration)
class BasicContainerWidget extends StatelessWidget {
  const BasicContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ตัวอย่าง Container ที่มี padding และพื้นหลัง'),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blueAccent),
          ),
          child: const Text('เนื้อหาใน Container'),
        ),
        const SizedBox(height: 16),
        const Text('Container ที่มี margin และเงา'),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6, offset: const Offset(0, 3))],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text('Container ที่มีเงาและ margin'),
        ),
        const SizedBox(height: 16),
        const Text('Container แบบวงกลม (ใช้ BoxDecoration.shape):'),
        const SizedBox(height: 8),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.purple.shade200,
            shape: BoxShape.circle,
          ),
          child: const Center(child: Text('Circle')),
        ),
        const SizedBox(height: 16),
        const Text('ตัวอย่างพื้นหลังแบบ Gradient:'),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.orange.shade200, Colors.deepOrange.shade200]),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text('Container ที่มีพื้นหลังไล่สี'),
        ),
        const SizedBox(height: 16),
        const Text('การใช้ Alignment จัดตำแหน่ง Child:'),
        const SizedBox(height: 8),
        Container(
          height: 100,
          width: double.infinity,
          color: Colors.grey.shade200,
          alignment: Alignment.bottomRight,
          child: const Text('อยู่มุมขวาล่าง'),
        ),
        const SizedBox(height: 16),
        const Text('การใช้ Transform (หมุน):'),
        const SizedBox(height: 8),
        Container(
          transform: Matrix4.rotationZ(0.1), // หมุน 0.1 radians
          transformAlignment: Alignment.center,
          color: Colors.green.shade100,
          padding: const EdgeInsets.all(16),
          child: const Text('Container นี้ถูกหมุน'),
        ),
      ],
    );
  }
}

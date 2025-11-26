import 'package:flutter/material.dart';

class ClipWidgetsExample extends StatelessWidget {
  const ClipWidgetsExample({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ClipRect ตัวอย่าง'),
          const SizedBox(height: 8),
          ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: 0.6,
              child: Container(height: 120, color: Colors.purpleAccent, child: const Center(child: Text('ClipRect'))),
            ),
          ),
          const SizedBox(height: 12),
          const Text('ClipOval ตัวอย่าง'),
          const SizedBox(height: 8),
          ClipOval(
            child: Container(width: 120, height: 120, color: Colors.greenAccent, child: const Center(child: Icon(Icons.pets, size: 48))),
          ),
          const SizedBox(height: 12),
          const Text('ClipPath ตัวอย่าง (รูปสามเหลี่ยม)'),
          const SizedBox(height: 8),
          ClipPath(
            clipper: _TriangleClipper(),
            child: Container(height: 120, color: Colors.orangeAccent, child: const Center(child: Text('ClipPath'))),
          ),
          const SizedBox(height: 12),
          const Text('การตัดรูปทรงช่วยให้เราสร้าง UI ที่ไม่ใช่สี่เหลี่ยมได้ตามต้องการ'),
        ],
      ),
    );
  }
}

class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

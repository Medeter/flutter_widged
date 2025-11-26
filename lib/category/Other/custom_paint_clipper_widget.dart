import 'package:flutter/material.dart';

class CustomPaintClipperWidget extends StatelessWidget {
  const CustomPaintClipperWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('CustomPaint ตัวอย่าง', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          SizedBox(
            height: 140,
            child: CustomPaint(
              painter: _StarPainter(),
              child: Container(),
            ),
          ),
          const SizedBox(height: 16),
          const Text('CustomClipper ตัวอย่าง', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          ClipPath(
            clipper: _WaveClipper(),
            child: Container(
              height: 120,
              color: Colors.teal.shade300,
              child: const Center(child: Text('พื้นที่ถูกตัดด้วย CustomClipper', style: TextStyle(color: Colors.white))),
            ),
          ),
          const SizedBox(height: 8),
          const Text('ตัวอย่างนี้แสดงการวาดและตัดรูปร่างเองด้วย CustomPainter และ CustomClipper', style: TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

class _StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.orange;
    final path = Path();
    final w = size.width;
    final h = size.height;
    path.moveTo(w * 0.5, 0);
    path.lineTo(w * 0.62, h * 0.35);
    path.lineTo(w, h * 0.38);
    path.lineTo(w * 0.69, h * 0.62);
    path.lineTo(w * 0.8, h);
    path.lineTo(w * 0.5, h * 0.78);
    path.lineTo(w * 0.2, h);
    path.lineTo(w * 0.31, h * 0.62);
    path.lineTo(0, h * 0.38);
    path.lineTo(w * 0.38, h * 0.35);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 30);
    path.quadraticBezierTo(size.width / 4, size.height, size.width / 2, size.height - 30);
    path.quadraticBezierTo(size.width * 3 / 4, size.height - 60, size.width, size.height - 30);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

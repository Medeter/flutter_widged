import 'package:flutter/material.dart';

/// ตัวอย่าง TweenAnimationBuilder: กำหนดการเคลื่อนไหวเอง
class TweenAnimationWidgetExample extends StatelessWidget {
  const TweenAnimationWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('TweenAnimationBuilder: สร้าง animation ด้วย tween'),
      const SizedBox(height: 8),
      TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(seconds: 2),
        builder: (context, value, child) {
          return Opacity(opacity: value, child: Transform.scale(scale: 0.5 + value * 0.5, child: child));
        },
        child: Container(width: 120, height: 120, color: Colors.indigo, child: const Center(child: Text('Tween'))),
      ),
    ]);
  }
}

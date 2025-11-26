import 'package:flutter/material.dart';

/// ตัวอย่าง AnimatedOpacity: เฟดเข้า/ออก
class AnimatedOpacityWidgetExample extends StatefulWidget {
  const AnimatedOpacityWidgetExample({super.key});

  @override
  State<AnimatedOpacityWidgetExample> createState() => _AnimatedOpacityWidgetExampleState();
}

class _AnimatedOpacityWidgetExampleState extends State<AnimatedOpacityWidgetExample> {
  double _opacity = 1.0;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('AnimatedOpacity: เฟดเข้า/ออก'),
      const SizedBox(height: 8),
      Center(
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 500),
          opacity: _opacity,
          child: Container(width: 120, height: 120, color: Colors.green, child: const Center(child: Text('Fade'))),
        ),
      ),
      const SizedBox(height: 12),
      ElevatedButton(onPressed: () => setState(() => _opacity = _opacity == 1.0 ? 0.2 : 1.0), child: const Text('Toggle Opacity')),
    ]);
  }
}

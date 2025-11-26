import 'package:flutter/material.dart';

/// ตัวอย่าง AnimatedContainer: เปลี่ยนขนาดและสีแบบ transition
class AnimatedContainerWidgetExample extends StatefulWidget {
  const AnimatedContainerWidgetExample({super.key});

  @override
  State<AnimatedContainerWidgetExample> createState() => _AnimatedContainerWidgetExampleState();
}

class _AnimatedContainerWidgetExampleState extends State<AnimatedContainerWidgetExample> {
  bool _big = false;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('AnimatedContainer: Container ที่มี Transition'),
      const SizedBox(height: 8),
      Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          width: _big ? 220 : 100,
          height: _big ? 220 : 100,
          decoration: BoxDecoration(color: _big ? Colors.blue : Colors.orange, borderRadius: BorderRadius.circular(_big ? 24 : 8)),
          child: const Center(child: Text('Animated')),
        ),
      ),
      const SizedBox(height: 12),
      ElevatedButton(onPressed: () => setState(() => _big = !_big), child: const Text('Toggle')),
    ]);
  }
}

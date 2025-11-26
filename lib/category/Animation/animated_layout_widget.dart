import 'package:flutter/material.dart';

/// ตัวอย่าง AnimatedAlign / AnimatedPositioned / AnimatedPadding
class AnimatedLayoutWidgetExample extends StatefulWidget {
  const AnimatedLayoutWidgetExample({super.key});

  @override
  State<AnimatedLayoutWidgetExample> createState() => _AnimatedLayoutWidgetExampleState();
}

class _AnimatedLayoutWidgetExampleState extends State<AnimatedLayoutWidgetExample> {
  bool _moved = false;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('AnimatedAlign / AnimatedPositioned / AnimatedPadding'),
      const SizedBox(height: 8),
      SizedBox(
        height: 160,
        child: Card(
          child: Stack(children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 400),
              left: _moved ? 140 : 8,
              top: 8,
              child: Container(width: 80, height: 80, color: Colors.purple, child: const Center(child: Text('P'))),
            ),
            AnimatedAlign(
              duration: const Duration(milliseconds: 400),
              alignment: _moved ? Alignment.bottomRight : Alignment.topLeft,
              child: const SizedBox(width: 0, height: 0),
            ),
          ]),
        ),
      ),
      const SizedBox(height: 8),
      AnimatedPadding(
        duration: const Duration(milliseconds: 400),
        padding: EdgeInsets.all(_moved ? 24 : 8),
        child: ElevatedButton(onPressed: () => setState(() => _moved = !_moved), child: const Text('Toggle Layout')),
      ),
    ]);
  }
}

import 'package:flutter/material.dart';

class GestureExampleWidget extends StatefulWidget {
  const GestureExampleWidget({super.key});

  @override
  State<GestureExampleWidget> createState() => _GestureExampleWidgetState();
}

class _GestureExampleWidgetState extends State<GestureExampleWidget> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('แตะแล้วนับ: $_taps', style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => setState(() => _taps++),
            onDoubleTap: () => setState(() => _taps += 2),
            onLongPress: () => setState(() => _taps = 0),
            child: Container(
              height: 120,
              color: Colors.blue.shade100,
              child: const Center(child: Text('GestureDetector: Tap / DoubleTap / LongPress')),
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('InkWell tapped'))),
              child: Container(
                height: 56,
                decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(8)),
                child: const Center(child: Text('InkWell (ripple effect)')),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text('ตัวอย่างนี้แสดงการตรวจจับการแตะและแสดงเอฟเฟกต์ของ InkWell'),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class IntrinsicSizeWidget extends StatelessWidget {
  const IntrinsicSizeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('IntrinsicHeight / IntrinsicWidth ตัวอย่าง'),
          const SizedBox(height: 12),
          Container(
            color: Colors.grey.shade200,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                IntrinsicHeight(
                  child: Row(
                    children: [
                      ColoredBox(color: Colors.amber, child: SizedBox(width: 60, child: Center(child: Text('A')))),
                      SizedBox(width: 8),
                      ColoredBox(color: Colors.blueAccent, child: SizedBox(width: 30, height: 120, child: Center(child: Text('B')))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

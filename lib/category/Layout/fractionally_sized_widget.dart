import 'package:flutter/material.dart';

class FractionallySizedWidget extends StatelessWidget {
  const FractionallySizedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('FractionallySizedBox ตัวอย่าง'),
          const SizedBox(height: 12),
          Container(
            color: Colors.grey.shade300,
            width: 300,
            height: 120,
            child: const FractionallySizedBox(
              widthFactor: 0.6,
              heightFactor: 0.6,
              child: ColoredBox(color: Colors.orangeAccent, child: Center(child: Text('60% x 60%'))),
            ),
          ),
        ],
      ),
    );
  }
}

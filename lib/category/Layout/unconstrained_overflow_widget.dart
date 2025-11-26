import 'package:flutter/material.dart';

class UnconstrainedOverflowWidget extends StatelessWidget {
  const UnconstrainedOverflowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('UnconstrainedBox / OverflowBox ตัวอย่าง'),
          const SizedBox(height: 12),
          Container(
            color: Colors.grey.shade100,
            height: 140,
            child: Center(
              child: UnconstrainedBox(
                child: Container(color: Colors.orangeAccent, width: 300, height: 80, child: const Center(child: Text('UnconstrainedBox'))),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            color: Colors.grey.shade100,
            height: 120,
            child: Center(
              child: OverflowBox(
                maxWidth: 300,
                maxHeight: 120,
                child: Container(color: Colors.tealAccent, width: 220, height: 160, child: const Center(child: Text('OverflowBox'))),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

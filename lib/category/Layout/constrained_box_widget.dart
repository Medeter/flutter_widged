import 'package:flutter/material.dart';

class ConstrainedBoxWidget extends StatelessWidget {
  const ConstrainedBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('ConstrainedBox / SizedBox / LimitedBox ตัวอย่าง'),
          const SizedBox(height: 12),
          Container(
            color: Colors.grey.shade200,
            padding: const EdgeInsets.all(8),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 100, maxWidth: 200, minHeight: 50, maxHeight: 100),
              child: const Center(child: Text('ขนาดถูกจำกัด (min 100 - max 200)')),
            ),
          ),
          const SizedBox(height: 16),
          const Text('การเปรียบเทียบ: Tight vs Unconstrained'),
          const SizedBox(height: 8),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                color: Colors.green.shade50,
                padding: const EdgeInsets.all(8),
                child: ConstrainedBox(
                  constraints: const BoxConstraints.tightFor(width: 80, height: 80),
                  child: Container(color: Colors.green, child: const Center(child: Text('Tight'))),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                color: Colors.orange.shade50,
                padding: const EdgeInsets.all(8),
                child: UnconstrainedBox(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 120, minHeight: 40),
                    child: Container(color: Colors.orange, child: const Center(child: Text('Unconstrained'))),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Icon
class BasicIconWidget extends StatelessWidget {
  const BasicIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            Icon(Icons.star, size: 36, color: Colors.amber),
            Icon(Icons.favorite, size: 36, color: Colors.pink),
            Icon(Icons.home, size: 36, color: Colors.blue),
            Icon(Icons.settings, size: 28),
          ],
        ),
        const SizedBox(height: 12),
        const Text('ตัวอย่าง IconButton:'),
        Row(
          children: [
            IconButton(onPressed: null, icon: const Icon(Icons.play_arrow)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.pause)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.stop)),
          ],
        ),
      ],
    );
  }
}

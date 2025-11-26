import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ PopupMenuButton (เมนูป๊อปอัพ)
class PopupMenuButtonWidgetExample extends StatelessWidget {
  const PopupMenuButtonWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('PopupMenuButton: เมนูป๊อปอัพ'),
      const SizedBox(height: 8),
      PopupMenuButton<int>(
        onSelected: (v) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('เลือก: $v'))),
        itemBuilder: (context) => const [
          PopupMenuItem(value: 1, child: Text('ตัวเลือก 1')),
          PopupMenuItem(value: 2, child: Text('ตัวเลือก 2')),
          PopupMenuItem(value: 3, child: Text('ตัวเลือก 3')),
        ],
      ),
    ]);
  }
}

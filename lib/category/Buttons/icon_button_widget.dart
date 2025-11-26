import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ IconButton (ปุ่มไอคอน)
class IconButtonWidgetExample extends StatelessWidget {
  const IconButtonWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('IconButton: ปุ่มไอคอน'),
      const SizedBox(height: 8),
      Row(children: [
        IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('กด Play'))), icon: const Icon(Icons.play_arrow)),
        IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('กด Pause'))), icon: const Icon(Icons.pause)),
        IconButton(onPressed: () {}, icon: const Icon(Icons.stop)),
      ]),
    ]);
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ FloatingActionButton (ปุ่มลอย)
class FabWidgetExample extends StatefulWidget {
  const FabWidgetExample({super.key});

  @override
  State<FabWidgetExample> createState() => _FabWidgetExampleState();
}

class _FabWidgetExampleState extends State<FabWidgetExample> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('FloatingActionButton: ปุ่มลอย'),
      const SizedBox(height: 8),
      Card(child: SizedBox(height: 80, child: Center(child: Text('กดปุ่มลอย: $_count')))),
      const SizedBox(height: 8),
      Align(
        alignment: Alignment.centerLeft,
        child: FloatingActionButton(
          onPressed: () => setState(() => _count++),
          child: const Icon(Icons.add),
        ),
      ),
    ]);
  }
}

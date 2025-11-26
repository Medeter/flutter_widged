import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ GridView (ตารางเลื่อน)
class GridViewWidgetExample extends StatelessWidget {
  const GridViewWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Card(
        child: GridView.count(
          crossAxisCount: 3,
          padding: const EdgeInsets.all(8),
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          children: List.generate(12, (i) => Container(color: Colors.blue[(i % 9 + 1) * 100], child: Center(child: Text('Cell ${i + 1}')))),
        ),
      ),
    );
  }
}

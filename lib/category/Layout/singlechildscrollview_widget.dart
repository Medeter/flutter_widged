import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ SingleChildScrollView (เนื้อหาเดียวที่เลื่อนได้)
class SingleChildScrollViewWidgetExample extends StatelessWidget {
  const SingleChildScrollViewWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SizedBox(
        height: 300,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(20, (i) => Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Text('บรรทัดที่ ${i + 1}'))),
          ),
        ),
      ),
    );
  }
}

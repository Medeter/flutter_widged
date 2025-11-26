import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ ListView (รายการเลื่อน)
class ListViewWidgetExample extends StatelessWidget {
  const ListViewWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Card(
        child: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: 20,
          itemBuilder: (context, index) => ListTile(title: Text('รายการ ${index + 1}')),
        ),
      ),
    );
  }
}

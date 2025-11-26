import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ AppBar (แถบด้านบน)
class AppBarWidgetExample extends StatelessWidget {
  const AppBarWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('แถบด้านบนของหน้าจอ (AppBar)'),
        SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: Icon(Icons.info),
            title: Text('ตัวอย่าง AppBar title'),
            subtitle: Text('AppBar สามารถมี actions, leading และ bottom ได้'),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Drawer / EndDrawer (เมนูเลื่อนข้าง)
class DrawerWidgetExample extends StatelessWidget {
  const DrawerWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('เมนูเลื่อนข้าง (Drawer / EndDrawer)'),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.menu),
            title: const Text('เปิดเมนูจากด้านซ้าย/ขวา'),
            subtitle: const Text('ตัวอย่างนี้แสดงไอคอนและคำอธิบาย'),
            onTap: null,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ตัวอย่าง Drawer: เปิดได้จาก Scaffold')));
          },
          child: const Text('คำแนะนำการใช้งาน Drawer'),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

class ThemeWidget extends StatefulWidget {
  const ThemeWidget({super.key});

  @override
  State<ThemeWidget> createState() => _ThemeWidgetState();
}

class _ThemeWidgetState extends State<ThemeWidget> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: _isDark ? ThemeData.dark() : ThemeData.light(),
      child: Builder(builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isDark ? 'โหมด: มืด' : 'โหมด: สว่าง',
                style: theme.textTheme.titleLarge,
              ),
              SwitchListTile(
                title: const Text('เปลี่ยนธีม (เฉพาะตัวอย่าง)'),
                value: _isDark,
                onChanged: (v) => setState(() => _isDark = v),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {},
                child: const Text('ปุ่มตัวอย่าง'),
              ),
              const SizedBox(height: 8),
              Text(
                'ตัวอย่างนี้แสดงการใช้ `Theme` และ `ThemeData` เพื่อปรับลักษณะของวิดเจ็ตภายใน',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        );
      }),
    );
  }
}

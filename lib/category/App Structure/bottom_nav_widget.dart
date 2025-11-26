import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ BottomNavigationBar (เมนูด้านล่าง)
class BottomNavWidgetExample extends StatefulWidget {
  const BottomNavWidgetExample({super.key});

  @override
  State<BottomNavWidgetExample> createState() => _BottomNavWidgetExampleState();
}

class _BottomNavWidgetExampleState extends State<BottomNavWidgetExample> {
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('เมนูด้านล่าง (BottomNavigationBar)'),
        const SizedBox(height: 8),
        Card(
          child: SizedBox(
            height: 120,
            child: Center(child: Text('เลือกเมนู: $_current')),
          ),
        ),
        const SizedBox(height: 8),
        BottomNavigationBar(
          currentIndex: _current,
          onTap: (i) => setState(() => _current = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ],
    );
  }
}

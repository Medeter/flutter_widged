import 'package:flutter/material.dart';

class MaterialWidgetsExample extends StatefulWidget {
  const MaterialWidgetsExample({super.key});

  @override
  State<MaterialWidgetsExample> createState() => _MaterialWidgetsExampleState();
}

class _MaterialWidgetsExampleState extends State<MaterialWidgetsExample> {
  bool _switchVal = false;

  void _showSnack() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ตัวอย่าง SnackBar (Material)')));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Material Widgets (Android style)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: _showSnack, child: const Text('Show SnackBar')),
          const SizedBox(height: 8),
          FloatingActionButton(onPressed: _showSnack, child: const Icon(Icons.add)),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Switch Example'),
            value: _switchVal,
            onChanged: (v) => setState(() => _switchVal = v),
          ),
          const SizedBox(height: 12),
          const Text('ตัวอย่างนี้แสดงวิดเจ็ตสไตล์ Material เช่น SnackBar, FAB, Switch'),
        ],
      ),
    );
  }
}

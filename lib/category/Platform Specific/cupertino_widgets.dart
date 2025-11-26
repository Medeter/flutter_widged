import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors; // for simple coloring

class CupertinoWidgetsExample extends StatefulWidget {
  const CupertinoWidgetsExample({super.key});

  @override
  State<CupertinoWidgetsExample> createState() => _CupertinoWidgetsExampleState();
}

class _CupertinoWidgetsExampleState extends State<CupertinoWidgetsExample> {
  bool _value = false;
  int _segment = 0;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Cupertino Examples')),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Cupertino Widgets (iOS style)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              CupertinoButton.filled(
                onPressed: () => showCupertinoDialog(
                  context: context,
                  builder: (ctx) => CupertinoAlertDialog(
                    title: const Text('Cupertino Dialog'),
                    content: const Text('นี่คือตัวอย่าง dialog แบบ Cupertino'),
                    actions: [
                      CupertinoDialogAction(child: const Text('OK'), onPressed: () => Navigator.of(ctx).pop()),
                    ],
                  ),
                ),
                child: const Text('Show Dialog'),
              ),
              const SizedBox(height: 12),
              Row(children: [
                const Text('Switch: '),
                CupertinoSwitch(value: _value, onChanged: (v) => setState(() => _value = v)),
              ]),
              const SizedBox(height: 12),
              CupertinoSegmentedControl<int>(
                children: const {0: Text('One'), 1: Text('Two')},
                groupValue: _segment,
                onValueChanged: (v) => setState(() => _segment = v),
              ),
              const SizedBox(height: 12),
              Container(height: 60, color: Colors.grey.shade200, child: const Center(child: Text('พื้นที่ตัวอย่างสำหรับ Cupertino'))),
            ],
          ),
        ),
      ),
    );
  }
}

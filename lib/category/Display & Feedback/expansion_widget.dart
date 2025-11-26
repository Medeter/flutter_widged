import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ ExpansionPanel / ExpansionTile
class ExpansionWidgetExample extends StatefulWidget {
  const ExpansionWidgetExample({super.key});

  @override
  State<ExpansionWidgetExample> createState() => _ExpansionWidgetExampleState();
}

class _ExpansionWidgetExampleState extends State<ExpansionWidgetExample> {
  final List<bool> _open = [false, false];

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('ExpansionPanel / ExpansionTile: รายการที่ขยายได้'),
      const SizedBox(height: 8),
      ExpansionPanelList(
        expansionCallback: (i, isOpen) => setState(() => _open[i] = !isOpen),
        children: [
          ExpansionPanel(headerBuilder: (ctx, isOpen) => const ListTile(title: Text('Panel 1')), body: const Padding(padding: EdgeInsets.all(12), child: Text('รายละเอียด 1')), isExpanded: _open[0]),
          ExpansionPanel(headerBuilder: (ctx, isOpen) => const ListTile(title: Text('Panel 2')), body: const Padding(padding: EdgeInsets.all(12), child: Text('รายละเอียด 2')), isExpanded: _open[1]),
        ],
      ),
      const SizedBox(height: 12),
      const ExpansionTile(title: Text('Tile example'), children: [ListTile(title: Text('Child 1')), ListTile(title: Text('Child 2'))]),
    ]);
  }
}

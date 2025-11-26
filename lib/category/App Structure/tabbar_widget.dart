import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ TabBar / TabBarView (หน้าหลายแท็บ)
class TabBarWidgetExample extends StatelessWidget {
  const TabBarWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('การใช้งาน TabBar และ TabBarView'),
          const SizedBox(height: 8),
          Container(
            height: 200,
            decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300)),
            child: Column(
              children: const [
                TabBar(tabs: [Tab(text: 'A'), Tab(text: 'B'), Tab(text: 'C')]),
                Expanded(
                  child: TabBarView(children: [
                    Center(child: Text('แท็บ A')),
                    Center(child: Text('แท็บ B')),
                    Center(child: Text('แท็บ C')),
                  ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

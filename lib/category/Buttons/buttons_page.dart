import 'package:flutter/material.dart';
import 'buttons_exports.dart';

/// หน้ารวมตัวอย่าง Buttons
class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = <Map<String, Widget>>[
      {'ElevatedButton': const ElevatedButtonWidgetExample()},
      {'TextButton': const TextButtonWidgetExample()},
      {'OutlinedButton': const OutlinedButtonWidgetExample()},
      {'IconButton': const IconButtonWidgetExample()},
      {'FloatingActionButton (FAB)': const FabWidgetExample()},
      {'PopupMenuButton': const PopupMenuButtonWidgetExample()},
    ];

    final tabs = examples.map((e) => e.keys.first).toList();
    final views = examples.map((e) => e.values.first).toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Buttons'),
          bottom: TabBar(isScrollable: true, tabs: tabs.map((t) => Tab(text: t)).toList()),
        ),
        body: TabBarView(
          children: views.map((w) => SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [w]),
          )).toList(),
        ),
      ),
    );
  }
}

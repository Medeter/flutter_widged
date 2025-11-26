import 'package:flutter/material.dart';
import 'advanced_layout_exports.dart';

/// หน้ารวมตัวอย่าง Advanced Layout
class AdvancedLayoutPage extends StatelessWidget {
  const AdvancedLayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = <Map<String, Widget>>[
      {'MediaQuery': const MediaQueryWidgetExample()},
      {'LayoutBuilder': const LayoutBuilderWidgetExample()},
      {'CustomScrollView': const CustomScrollViewWidgetExample()},
      {'Sliver (AppBar/List/Grid)': const SliverWidgetExample()},
      {'Draggable': const DraggableWidgetExample()},
      {'DragTarget / LongPressDraggable': const DragTargetsWidgetExample()},
    ];

    final tabs = examples.map((e) => e.keys.first).toList();
    final views = examples.map((e) => e.values.first).toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Advanced Layout'),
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

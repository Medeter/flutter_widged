import 'package:flutter/material.dart';
import 'app_structure_exports.dart';

/// หน้ารวมตัวอย่าง App Structure (Scaffold, AppBar, Drawer, BottomNav, TabBar, App)
class AppStructurePage extends StatelessWidget {
  const AppStructurePage({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = <Map<String, Widget>>[
      {'Scaffold': const ScaffoldWidgetExample()},
      {'AppBar': const AppBarWidgetExample()},
      {'Drawer/EndDrawer': const DrawerWidgetExample()},
      {'BottomNavigationBar': const BottomNavWidgetExample()},
      {'TabBar/TabBarView': const TabBarWidgetExample()},
      {'MaterialApp/CupertinoApp': const AppWidgetExample()},
    ];

    final tabs = examples.map((e) => e.keys.first).toList();
    final views = examples.map((e) => e.values.first).toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('App Structure'),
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

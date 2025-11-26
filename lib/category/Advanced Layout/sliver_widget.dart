import 'package:flutter/material.dart';

/// ตัวอย่าง Sliver: SliverAppBar / SliverList / SliverGrid
class SliverWidgetExample extends StatelessWidget {
  const SliverWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Card(
        child: CustomScrollView(
          slivers: [
            const SliverAppBar(pinned: true, expandedHeight: 120, flexibleSpace: FlexibleSpaceBar(title: Text('Sliver Sample'))),
            SliverGrid.count(crossAxisCount: 3, children: List.generate(9, (i) => Container(margin: const EdgeInsets.all(6), color: Colors.blue[(i % 9 + 1) * 100], child: Center(child: Text('G${i + 1}'))))),
            SliverList(delegate: SliverChildListDelegate(List.generate(5, (i) => ListTile(title: Text('List ${i + 1}'))))),
          ],
        ),
      ),
    );
  }
}

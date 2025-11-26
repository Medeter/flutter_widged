import 'package:flutter/material.dart';
import 'other_exports.dart';
import 'graphs_page_v2.dart';

class OtherPage extends StatelessWidget {
  const OtherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 9,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Other'),
          bottom: TabBar(
            isScrollable: true,
            tabs: const [
              Tab(text: 'Theme'),
              Tab(text: 'Navigator'),
              Tab(text: 'Future/Stream'),
              Tab(text: 'CustomPaint'),
              Tab(text: 'Gesture'),
              Tab(text: 'Clip'),
              Tab(text: 'PageView'),
              Tab(text: 'Graphs'),
              Tab(text: 'Graphs V2'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ThemeWidget(),
            NavigatorRoutesWidget(),
            FutureStreamBuilderWidget(),
            CustomPaintClipperWidget(),
            GestureExampleWidget(),
            ClipWidgetsExample(),
            PageViewExample(),
            GraphsPage(),
            GraphsPageV2(),
          ],
        ),
      ),
    );
  }
}

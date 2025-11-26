import 'package:flutter/material.dart';
import 'animation_exports.dart';

/// หน้ารวมตัวอย่าง Animation
class AnimationPage extends StatelessWidget {
  const AnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = <Map<String, Widget>>[
      {'AnimatedContainer': const AnimatedContainerWidgetExample()},
      {'AnimatedOpacity': const AnimatedOpacityWidgetExample()},
      {'AnimatedAlign / Positioned / Padding': const AnimatedLayoutWidgetExample()},
      {'Hero': const HeroWidgetExample()},
      {'TweenAnimationBuilder': const TweenAnimationWidgetExample()},
      {'AnimatedList / AnimatedSwitcher': const AnimatedListSwitcherWidgetExample()},
    ];

    final tabs = examples.map((e) => e.keys.first).toList();
    final views = examples.map((e) => e.values.first).toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Animation'),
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

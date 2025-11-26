import 'package:flutter/material.dart';

class PageViewExample extends StatefulWidget {
  const PageViewExample({super.key});

  @override
  State<PageViewExample> createState() => _PageViewExampleState();
}

class _PageViewExampleState extends State<PageViewExample> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView(
            controller: _controller,
            onPageChanged: (p) => setState(() => _page = p),
            children: [
              Container(color: Colors.redAccent, child: const Center(child: Text('Page 1'))),
              Container(color: Colors.blueAccent, child: const Center(child: Text('Page 2'))),
              Container(color: Colors.greenAccent, child: const Center(child: Text('Page 3'))),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _page == i ? 20 : 8,
              height: 8,
              decoration: BoxDecoration(color: _page == i ? Colors.black : Colors.grey, borderRadius: BorderRadius.circular(4)),
            )),
          ),
        ),
      ],
    );
  }
}

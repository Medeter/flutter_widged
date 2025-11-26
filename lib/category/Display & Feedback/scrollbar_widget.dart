import 'package:flutter/material.dart';

class ScrollbarWidget extends StatelessWidget {
  const ScrollbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(50, (i) => 'Item ${i + 1}');
    final ScrollController controller = ScrollController();
    return StatefulBuilder(builder: (context, setState) {
      bool thumb = false;
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('แสดง thumb ตลอดเวลา'),
                StatefulBuilder(builder: (ctx, s2) {
                  return Switch(value: thumb, onChanged: (v) => s2(() => thumb = v));
                })
              ],
            ),
            Expanded(
              child: Scrollbar(
                controller: controller,
                thumbVisibility: thumb,
                child: ListView.builder(
                  controller: controller,
                  itemCount: items.length,
                  itemBuilder: (ctx, i) => ListTile(title: Text(items[i])),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

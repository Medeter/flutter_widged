import 'package:flutter/material.dart';

/// ตัวอย่าง AnimatedList และ AnimatedSwitcher
class AnimatedListSwitcherWidgetExample extends StatefulWidget {
  const AnimatedListSwitcherWidgetExample({super.key});

  @override
  State<AnimatedListSwitcherWidgetExample> createState() => _AnimatedListSwitcherWidgetExampleState();
}

class _AnimatedListSwitcherWidgetExampleState extends State<AnimatedListSwitcherWidgetExample> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<int> _items = [0, 1, 2];
  int _next = 3;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('AnimatedList: เพิ่ม/ลบ พร้อม animation'),
      const SizedBox(height: 8),
      SizedBox(
        height: 140,
        child: Card(
          child: AnimatedList(
            key: _listKey,
            initialItemCount: _items.length,
            itemBuilder: (ctx, index, animation) {
              final item = _items[index];
              return SizeTransition(sizeFactor: animation, child: ListTile(title: Text('Item $item')));
            },
          ),
        ),
      ),
      Row(children: [
        ElevatedButton(
          onPressed: () {
            final index = _items.length;
            _items.add(_next++);
            _listKey.currentState?.insertItem(index);
          },
          child: const Text('Add'),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () {
            if (_items.isEmpty) return;
            final removed = _items.removeLast();
            _listKey.currentState?.removeItem(_items.length, (ctx, animation) => SizeTransition(sizeFactor: animation, child: ListTile(title: Text('Removed $removed'))));
          },
          child: const Text('Remove'),
        ),
      ]),

      const SizedBox(height: 12),
      const Text('AnimatedSwitcher: สลับ widget พร้อม effect'),
      const SizedBox(height: 8),
      _SwitcherExample(),
    ]);
  }
}

class _SwitcherExample extends StatefulWidget {
  @override
  State<_SwitcherExample> createState() => _SwitcherExampleState();
}

class _SwitcherExampleState extends State<_SwitcherExample> {
  bool _first = true;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: _first ? Container(key: const ValueKey(1), width: 120, height: 60, color: Colors.blue, child: const Center(child: Text('A'))) : Container(key: const ValueKey(2), width: 120, height: 60, color: Colors.orange, child: const Center(child: Text('B'))),
      ),
      const SizedBox(height: 8),
      ElevatedButton(onPressed: () => setState(() => _first = !_first), child: const Text('Toggle Switcher')),
    ]);
  }
}

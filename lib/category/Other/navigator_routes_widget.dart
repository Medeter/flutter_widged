import 'package:flutter/material.dart';

class NavigatorRoutesWidget extends StatelessWidget {
  const NavigatorRoutesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('ตัวอย่างการเปลี่ยนหน้า (Navigator / Routes)', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const _DetailPage()));
            },
            child: const Text('เปิดหน้าใหม่ (push)'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const _DetailPage(replaced: true)));
            },
            child: const Text('เปลี่ยนหน้าแบบ replace'),
          ),
        ],
      ),
    );
  }
}

class _DetailPage extends StatelessWidget {
  final bool replaced;
  const _DetailPage({this.replaced = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(replaced ? 'Replaced Page' : 'Detail Page')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('หน้านี้ถูกเปิดโดย Navigator'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('กลับ'),
            ),
          ],
        ),
      ),
    );
  }
}

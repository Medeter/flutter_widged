import 'package:flutter/material.dart';

class RouterWidget extends StatelessWidget {
  const RouterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () async {
          // Simple Navigator 2.0 placeholder – for demo we push a named route using Navigator
          await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const _RouterDetail()));
        },
        child: const Text('Open Router demo (simple)'),
      ),
    );
  }
}

class _RouterDetail extends StatelessWidget {
  const _RouterDetail();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Router detail')),
      body: const Center(child: Text('นี่คือตัวอย่างพื้นฐานสำหรับ Navigation / Router (placeholder)')),
    );
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่าง Hero: ข้ามหน้าพร้อม transition
class HeroWidgetExample extends StatelessWidget {
  const HeroWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Hero: ข้ามหน้าพร้อม Transition'),
      const SizedBox(height: 8),
      GestureDetector(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const _HeroDestination())),
        child: Hero(tag: 'hero-cow', child: Image.asset('lib/รูปวัว/วัวนมข้างขวา.jpg', width: 120, height: 80, fit: BoxFit.cover, errorBuilder: (ctx, e, s) => const SizedBox(width: 120, height: 80, child: Center(child: Text('(ไม่พบรูป)'))))),
      ),
      const SizedBox(height: 8),
      const Text('แตะรูปเพื่อดู transition ข้ามหน้า'),
    ]);
  }
}

class _HeroDestination extends StatelessWidget {
  const _HeroDestination({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Destination')),
      body: Center(child: Hero(tag: 'hero-cow', child: Image.asset('lib/รูปวัว/วัวนมข้างขวา.jpg', fit: BoxFit.cover, errorBuilder: (ctx, e, s) => const SizedBox(child: Text('(ไม่พบรูป)'))))),
    );
  }
}

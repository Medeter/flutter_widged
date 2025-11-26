import 'package:flutter/material.dart';

/// ตัวอย่างการใช้รูปภาพโดยใช้เฉพาะไฟล์ใน `lib/รูปวัว/` เท่านั้น
class BasicImageWidget extends StatelessWidget {
  const BasicImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
              Image.asset(
                'lib/รูปวัว/วัวนมข้างขวา.jpg',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(
                  width: 150,
                  height: 150,
                  child: Center(child: Text('(ไม่พบ: วัวนมข้างขวา.jpg)')),
                ),
              ),
              Image.asset(
                'lib/รูปวัว/วัวนมข้างซ้าย.jpg',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(
                  width: 150,
                  height: 150,
                  child: Center(child: Text('(ไม่พบ: วัวนมข้างซ้าย.jpg)')),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Stack และ Positioned
class StackWidget extends StatelessWidget {
  const StackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ตัวอย่าง Stack พื้นฐาน'),
        const SizedBox(height: 8),
        Stack(
          children: <Widget>[
            Container(
              width: 150,
              height: 150,
              color: Colors.red.shade100,
            ),
            Container(
              width: 120,
              height: 120,
              color: Colors.green.shade100,
            ),
            Container(
              width: 90,
              height: 90,
              color: Colors.blue.shade100,
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text('ตัวอย่าง Stack ร่วมกับ Positioned'),
        const SizedBox(height: 8),
        Container(
          height: 200,
          color: Colors.grey.shade200,
          child: Stack(
            children: <Widget>[
              const Center(child: Text('พื้นหลัง')),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.yellow,
                  child: const Text('Top-Left'),
                ),
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.orange,
                  child: const Text('Bottom-Right'),
                ),
              ),
              const Positioned.fill(
                top: 50,
                bottom: 50,
                left: 50,
                right: 50,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.symmetric(
                      vertical: BorderSide(width: 2, color: Colors.purple),
                      horizontal: BorderSide(width: 4, color: Colors.teal),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

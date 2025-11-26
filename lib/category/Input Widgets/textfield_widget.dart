import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ TextField / TextFormField (กล่องกรอกข้อความ)
class TextFieldWidgetExample extends StatelessWidget {
  const TextFieldWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('TextField: กล่องกรอกข้อความธรรมดา'),
        const SizedBox(height: 8),
        TextField(controller: controller, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'พิมพ์ข้อความที่นี่')),
        const SizedBox(height: 12),
        const Text('TextFormField: ใช้ร่วมกับ Form เพื่อ validation'),
        const SizedBox(height: 8),
        Form(
          child: Column(children: [
            TextFormField(decoration: InputDecoration(border: OutlineInputBorder(), hintText: 'ตัวอย่าง TextFormField')),
          ]),
        ),
      ],
    );
  }
}

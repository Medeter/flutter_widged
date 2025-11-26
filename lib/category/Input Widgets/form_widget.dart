import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Form และการตรวจสอบค่าด้วย validator
class FormWidgetExample extends StatefulWidget {
  const FormWidgetExample({super.key});

  @override
  State<FormWidgetExample> createState() => _FormWidgetExampleState();
}

class _FormWidgetExampleState extends State<FormWidgetExample> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Form: จัดการการตรวจสอบข้อมูล'),
        const SizedBox(height: 8),
        Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'ชื่อ', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.isEmpty) ? 'กรุณากรอกชื่อ' : null,
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ข้อมูลถูกต้อง')));
                }
              },
              child: const Text('ตรวจสอบ'),
            ),
          ]),
        ),
      ],
    );
  }
}

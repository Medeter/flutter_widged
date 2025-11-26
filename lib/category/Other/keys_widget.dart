import 'package:flutter/material.dart';

class KeysWidget extends StatefulWidget {
  const KeysWidget({super.key});

  @override
  State<KeysWidget> createState() => _KeysWidgetState();
}

class _KeysWidgetState extends State<KeysWidget> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Form(
            key: _formKey,
            child: TextFormField(
              decoration: const InputDecoration(labelText: 'ชื่อ'),
              validator: (v) => (v == null || v.isEmpty) ? 'กรุณากรอก' : null,
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ผ่านการตรวจสอบ')));
              }
            },
            child: const Text('ตรวจสอบ (GlobalKey)'),
          )
        ],
      ),
    );
  }
}

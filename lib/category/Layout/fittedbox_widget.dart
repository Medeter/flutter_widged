import 'package:flutter/material.dart';

class FittedBoxWidget extends StatelessWidget {
  const FittedBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: Colors.grey.shade200,
        width: 200,
        height: 120,
        child: const FittedBox(
          fit: BoxFit.contain,
          child: Text('FittedBox ขยาย/ย่อข้อความให้พอดี'),
        ),
      ),
    );
  }
}

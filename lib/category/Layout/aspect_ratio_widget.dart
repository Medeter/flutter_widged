import 'package:flutter/material.dart';

class AspectRatioWidget extends StatelessWidget {
  const AspectRatioWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text('AspectRatio ตัวอย่าง'),
          SizedBox(height: 12),
          AspectRatio(
            aspectRatio: 16 / 9,
            child: ColoredBox(color: Colors.blueAccent, child: Center(child: Text('16:9'))),
          ),
        ],
      ),
    );
  }
}

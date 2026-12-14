import 'package:flutter/material.dart';

class DSDTScreen extends StatelessWidget {
  const DSDTScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F7FA),
      child: const Center(
        child: Text(
          'Danh sách đặt tằm',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ThanhChiTietHeader extends StatelessWidget {
  final String title;

  final VoidCallback? onOpen;
  final VoidCallback? onClose;

  final bool showOpen;
  final bool showClose;

  const ThanhChiTietHeader({
    super.key,
    required this.title,
    this.onOpen,
    this.onClose,
    this.showOpen = true,
    this.showClose = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),

          if (showOpen)
            IconButton(
              onPressed: onOpen,
              icon: const Icon(Icons.open_in_new, size: 18),
              tooltip: 'Mở',
            ),

          if (showClose)
            IconButton(
              onPressed: onClose,
              icon: const Icon(Icons.close, size: 18),
              tooltip: 'Đóng',
            ),
        ],
      ),
    );
  }
}

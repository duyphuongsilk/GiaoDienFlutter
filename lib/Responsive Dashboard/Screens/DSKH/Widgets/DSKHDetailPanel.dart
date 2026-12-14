import 'package:flutter/material.dart';

import '../../../Widgets/DSDUNGCHUNG/ThanhChiTietHeader.dart';
import '../Models/DSKH_Model.dart';

class DSKHDetailPanel extends StatelessWidget {
  final DSKH dskh;
  final bool showHeader;

  const DSKHDetailPanel({
    super.key,
    required this.dskh,
    this.showHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xfff5f6f8),
        border: Border(right: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        children: [
          if (showHeader)
            ThanhChiTietHeader(
              title: '${dskh.TEN_KH} - ${dskh.SDT}',
              onOpen: () {},
              onClose: () {},
            ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: _buildCustomerCard(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerCard() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFFE5E5E5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.65,
            child: Image.asset(
              dskh.Image,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) {
                return Container(
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.person, color: Colors.grey),
                );
              },
            ),
          ),

          const SizedBox(height: 14),

          Text(
            '\$ ${dskh.No_Cuoi_Ki}',
            style: const TextStyle(
              color: Colors.red,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            dskh.TEN_KH,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 14,
              decoration: TextDecoration.lineThrough,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            '\$ ${dskh.cccd}',
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              TextButton(onPressed: () {}, child: const Text('EDIT')),

              const Spacer(),

              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.edit_outlined, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

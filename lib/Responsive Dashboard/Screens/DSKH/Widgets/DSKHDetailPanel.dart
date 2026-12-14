import 'package:flutter/material.dart';

import '../../../Widgets/DSDUNGCHUNG/ThanhChiTietHeader.dart';
import '../Models/DSKH_Model.dart';

class DSKHDetailPanel extends StatelessWidget {
  final Customer customer;
  final bool showHeader;

  const DSKHDetailPanel({
    super.key,
    required this.customer,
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
              title: '${customer.name} - ${customer.phoneNumbers.join(', ')}',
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
          _buildIdentityImage(),

          const SizedBox(height: 14),

          Text(
            formatVnd(customer.currentDebtVnd),
            style: const TextStyle(
              color: Colors.red,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            customer.name,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 14,
              decoration: TextDecoration.lineThrough,
            ),
          ),

          const SizedBox(height: 20),
          _detailRow('Mã khách hàng', customer.id),
          _detailRow('Số điện thoại', customer.phoneNumbers.join(', ')),
          _detailRow('Loại khách', customer.type.label),
          _detailRow('Số CCCD', customer.identityNumber),
          _detailRow('Ngày sinh', customer.birthDate),
          _detailRow('Địa chỉ', customer.address),
          _detailRow('Nợ đầu kỳ', formatVnd(customer.openingDebtVnd)),
          _detailRow('Ghi chú', customer.note),
          _detailRow('Ngày tạo', formatCustomerDate(customer.createdAt)),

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

  Widget _buildIdentityImage() {
    final hasStoredImage = customer.cccdStoragePath?.isNotEmpty ?? false;

    return AspectRatio(
      aspectRatio: 1.65,
      child: Container(
        color: Colors.grey.shade200,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              hasStoredImage ? Icons.lock_outline : Icons.badge_outlined,
              size: 36,
              color: Colors.grey.shade700,
            ),
            const SizedBox(height: 8),
            Text(
              hasStoredImage
                  ? 'Ảnh CCCD được lưu riêng tư'
                  : 'Chưa có ảnh CCCD',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String? value) {
    final displayValue = value?.trim();

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Text(
              displayValue == null || displayValue.isEmpty ? '—' : displayValue,
            ),
          ),
        ],
      ),
    );
  }
}

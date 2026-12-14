import 'package:flutter/material.dart';
import '../Models/DSKH_Model.dart';
import 'DSKHListItem.dart';

class DSKHListPanel extends StatelessWidget {
  final List<DSKH> DSKHS;
  final int selectedIndex;
  final ValueChanged<int> onDSKHSelected;
  final bool showHeader;

  const DSKHListPanel({
    super.key,
    required this.DSKHS,
    required this.selectedIndex,
    required this.onDSKHSelected,
    this.showHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        children: [
          if (showHeader) _buildHeader(),

          Expanded(
            child: ListView.builder(
              itemCount: DSKHS.length,
              itemBuilder: (context, index) {
                return DSKHListItem(
                  dskh: DSKHS[index],
                  selected: index == selectedIndex,
                  onTap: () => onDSKHSelected(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          const Text(
            'DSKH',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const Spacer(),

          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, size: 16),
            label: const Text('Add'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(64, 32),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),

          const SizedBox(width: 12),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.filter_list, size: 18),
            tooltip: 'Lọc',
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.open_in_full, size: 17),
            tooltip: 'Mở rộng',
          ),
        ],
      ),
    );
  }
}

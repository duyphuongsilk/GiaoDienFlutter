import 'package:flutter/material.dart';

class KhungDanhSachChiTietDesktop<T> extends StatelessWidget {
  final List<T> items;
  final int selectedIndex;

  final ValueChanged<int> onItemSelected;

  final Widget Function(BuildContext context, T item, int index) itemBuilder;

  final Widget Function(BuildContext context, T item) detailBuilder;

  final Widget? listHeader;

  const KhungDanhSachChiTietDesktop({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.itemBuilder,
    required this.detailBuilder,
    this.listHeader,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [_buildList(), _buildDetail(context)]);
  }

  Widget _buildList() {
    return Expanded(
      flex: 5,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(right: BorderSide(color: Colors.grey.shade300)),
        ),
        child: Column(
          children: [
            if (listHeader != null) listHeader!,

            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      onItemSelected(index);
                    },
                    child: itemBuilder(context, items[index], index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetail(BuildContext context) {
    if (items.isEmpty) {
      return const Expanded(
        flex: 9,
        child: Center(child: Text('Không có dữ liệu')),
      );
    }

    return Expanded(
      flex: 9,
      child: detailBuilder(context, items[selectedIndex]),
    );
  }
}

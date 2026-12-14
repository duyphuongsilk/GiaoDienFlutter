import 'package:flutter/material.dart';

class KhungDanhSachChiTietMobile<T> extends StatefulWidget {
  final List<T> items;

  final int selectedIndex;

  final ValueChanged<int> onItemSelected;

  final Widget Function(
    BuildContext context,
    T item,
    int index,
    VoidCallback onTap,
  )
  itemBuilder;

  final Widget Function(BuildContext context, T item) detailBuilder;

  final Widget? listHeader;

  final Widget? detailActionBar;

  // Tên hiển thị trên tab Detail
  final String Function(T item)? detailTabTitle;

  const KhungDanhSachChiTietMobile({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.itemBuilder,
    required this.detailBuilder,
    this.listHeader,
    this.detailActionBar,
    this.detailTabTitle,
  });

  @override
  State<KhungDanhSachChiTietMobile<T>> createState() =>
      _KhungDanhSachChiTietMobileState<T>();
}

class _KhungDanhSachChiTietMobileState<T>
    extends State<KhungDanhSachChiTietMobile<T>> {
  bool showDetail = false;

  bool hasOpenedDetail = false;

  @override
  void didUpdateWidget(covariant KhungDanhSachChiTietMobile<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Nếu index được thay đổi từ bên ngoài
    // thì Detail cũng cập nhật theo item mới.
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // =========================
        // TAB BAR
        // =========================
        _buildTabBar(),

        // =========================
        // NỘI DUNG
        // =========================
        Expanded(
          child:
              showDetail && widget.items.isNotEmpty
                  ? _buildDetail()
                  : _buildList(),
        ),
      ],
    );
  }

  // ============================================================
  // TAB BAR
  // ============================================================

  Widget _buildTabBar() {
    // Chưa mở Detail thì không hiển thị TabBar
    if (!hasOpenedDetail) {
      return const SizedBox.shrink();
    }

    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          // TAB DSKH
          Expanded(child: _buildListTab()),

          // TAB DETAIL
          if (widget.items.isNotEmpty)
            Expanded(flex: 2, child: _buildDetailTab()),
        ],
      ),
    );
  }

  Widget _buildListTab() {
    final selected = !showDetail;

    return InkWell(
      onTap: () {
        setState(() {
          showDetail = false;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.grey.shade50,
          border: Border(right: BorderSide(color: Colors.grey.shade300)),
        ),
        child: Text(
          'DSKH',
          style: TextStyle(
            color: selected ? Colors.black87 : Colors.grey.shade500,
            fontWeight: selected ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildDetailTab() {
    final item = widget.items[widget.selectedIndex];

    final title =
        widget.detailTabTitle != null
            ? widget.detailTabTitle!(item)
            : 'Chi tiết';

    return Container(
      padding: const EdgeInsets.only(left: 14, right: 4),
      decoration: BoxDecoration(
        color: showDetail ? Colors.white : Colors.grey.shade50,
        border: Border(right: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          // =========================
          // TÊN TAB
          // =========================
          Expanded(
            child: InkWell(
              onTap: () {
                setState(() {
                  showDetail = true;
                });
              },
              child: Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: showDetail ? Colors.black87 : Colors.grey.shade500,
                    fontWeight:
                        showDetail ? FontWeight.w500 : FontWeight.normal,
                  ),
                ),
              ),
            ),
          ),

          // =========================
          // NÚT X
          // =========================
          IconButton(
            onPressed: () {
              debugPrint('Đóng tab Detail');

              setState(() {
                hasOpenedDetail = false;
                showDetail = false;
              });
            },
            icon: const Icon(Icons.close, size: 18),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LIST
  // ============================================================

  Widget _buildList() {
    return Column(
      children: [
        if (widget.listHeader != null) widget.listHeader!,

        Expanded(
          child: ListView.builder(
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              final item = widget.items[index];

              return widget.itemBuilder(context, item, index, () {
                // Báo ra ngoài item nào được chọn
                widget.onItemSelected(index);

                // Mở Detail
                setState(() {
                  showDetail = true;
                  hasOpenedDetail = true;
                });
              });
            },
          ),
        ),
      ],
    );
  }

  // ============================================================
  // DETAIL
  // ============================================================

  Widget _buildDetail() {
    if (widget.items.isEmpty) {
      return const Center(child: Text('Không có dữ liệu'));
    }

    final item = widget.items[widget.selectedIndex];

    return Column(
      children: [
        // ActionBar
        if (widget.detailActionBar != null) widget.detailActionBar!,

        // Detail
        Expanded(child: widget.detailBuilder(context, item)),
      ],
    );
  }
}

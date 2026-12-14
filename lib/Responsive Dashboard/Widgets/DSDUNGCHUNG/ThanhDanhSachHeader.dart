import 'package:flutter/material.dart';

class ThanhDanhSachHeader extends StatelessWidget {
  final String title;

  final VoidCallback? onAdd;
  final VoidCallback? onFilter;
  final VoidCallback? onExpand;

  final bool showTitle;
  final bool showExpand;

  const ThanhDanhSachHeader({
    super.key,
    required this.title,
    this.onAdd,
    this.onFilter,
    this.onExpand,
    this.showTitle = true,
    this.showExpand = true,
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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showHeading = showTitle && constraints.maxWidth >= 260;
          final showExpandButton =
              showExpand && onExpand != null && constraints.maxWidth >= 220;

          return Row(
            children: [
              if (showHeading)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

              const Spacer(),

              if (onAdd != null)
                ElevatedButton.icon(
                  onPressed: onAdd,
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

              if (onAdd != null && onFilter != null) const SizedBox(width: 4),

              if (onFilter != null)
                IconButton(
                  onPressed: onFilter,
                  icon: const Icon(Icons.filter_list, size: 18),
                  tooltip: 'Lọc',
                ),

              if (showExpandButton)
                IconButton(
                  onPressed: onExpand,
                  icon: const Icon(Icons.open_in_full, size: 17),
                  tooltip: 'Mở rộng',
                ),
            ],
          );
        },
      ),
    );
  }
}

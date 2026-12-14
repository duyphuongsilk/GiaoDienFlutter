import 'package:flutter/material.dart';

class ActionBar extends StatelessWidget {
  // Các nút thao tác riêng của từng màn hình
  final List<Widget> leadingActions;

  // Các nút nằm bên phải
  final List<Widget> trailingActions;

  // Điều hướng Detail
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  // Mở rộng Detail
  final VoidCallback? onExpand;

  // Có hiển thị các nút điều hướng hay không
  final bool showNavigation;
  final bool showExpand;

  final bool previousEnabled;
  final bool nextEnabled;

  const ActionBar({
    super.key,
    this.leadingActions = const [],
    this.trailingActions = const [],
    this.onPrevious,
    this.onNext,
    this.onExpand,
    this.showNavigation = true,
    this.showExpand = true,
    this.previousEnabled = true,
    this.nextEnabled = true,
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
          final compact = constraints.maxWidth < 400;

          return Row(
            children: [
              if (leadingActions.isNotEmpty)
                Flexible(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(children: leadingActions),
                  ),
                )
              else
                const Spacer(),

              if (showNavigation) ...[
                IconButton(
                  constraints:
                      compact
                          ? const BoxConstraints(minWidth: 40, minHeight: 40)
                          : null,
                  padding: compact ? EdgeInsets.zero : null,
                  onPressed: previousEnabled ? onPrevious : null,
                  icon: const Icon(Icons.chevron_left, size: 22),
                  tooltip: 'Trước',
                ),

                IconButton(
                  constraints:
                      compact
                          ? const BoxConstraints(minWidth: 40, minHeight: 40)
                          : null,
                  padding: compact ? EdgeInsets.zero : null,
                  onPressed: nextEnabled ? onNext : null,
                  icon: const Icon(Icons.chevron_right, size: 22),
                  tooltip: 'Sau',
                ),
              ],

              if (showExpand && !compact)
                IconButton(
                  onPressed: onExpand,
                  icon: const Icon(Icons.open_in_full, size: 18),
                  tooltip: 'Mở rộng',
                ),

              ...trailingActions,
            ],
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutterlearning/Responsive%20Dashboard/Model/Icons.dart';

class SideMenu extends StatefulWidget {
  final bool expanded;

  final int selectedIndex;

  final ValueChanged<int> onItemSelected;

  const SideMenu({
    super.key,
    required this.expanded,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: widget.expanded ? 240 : 60,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Color(0xFFE5E5E5))),
      ),
      child: Scrollbar(
        controller: _scrollController,
        thumbVisibility: true,
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              // =========================
              // MENU CHÍNH
              // =========================
              ...List.generate(AppIcons.menuItems.length, (index) {
                final menuItem = AppIcons.menuItems[index];
                return _menuItem(
                  index: index,
                  icon: menuItem.icon,
                  title: menuItem.label,
                );
              }),

              const Divider(),

              // =========================
              // MENU PHỤ
              // =========================
              _menuItem(index: -1, icon: Icons.info_outline, title: 'About'),

              _menuItem(
                index: -2,
                icon: Icons.feedback_outlined,
                title: 'Feedback',
              ),

              _menuItem(index: -3, icon: Icons.apps, title: 'App Gallery'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuItem({
    required int index,
    required IconData icon,
    required String title,
  }) {
    final bool selected = widget.selectedIndex == index;

    return Container(
      height: 42,
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFE3F2FD) : Colors.transparent,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: InkWell(
        onTap: () {
          if (index >= 0) {
            widget.onItemSelected(index);
          }
        },
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        child: Row(
          children: [
            SizedBox(
              width: widget.expanded ? 64 : 59,
              child: Center(
                child: Icon(
                  icon,
                  size: 21,
                  color: selected ? Colors.blue : Colors.grey.shade700,
                ),
              ),
            ),

            if (widget.expanded) ...[
              const SizedBox(width: 4),

              Expanded(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected ? Colors.blue : Colors.black87,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

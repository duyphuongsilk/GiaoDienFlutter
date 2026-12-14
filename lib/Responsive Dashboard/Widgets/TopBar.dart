import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {
  final VoidCallback onMenuPressed;
  final String searchHint;

  const TopBar({
    super.key,
    required this.onMenuPressed,
    required this.searchHint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE5E5E5))),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showTitle = constraints.maxWidth >= 768;
          final showSecondaryActions = constraints.maxWidth >= 480;
          final showAvatar = constraints.maxWidth >= 280;

          return Row(
            children: [
              SizedBox(
                width: 64,
                child: IconButton(
                  onPressed: onMenuPressed,
                  icon: const Icon(Icons.menu),
                  tooltip: 'Menu',
                ),
              ),

              const SizedBox(width: 8),
              if (showTitle) ...[
                const Text(
                  'Phần mềm Duy Phương',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                ),
              ],
              Expanded(
                child: LayoutBuilder(
                  builder: (context, searchConstraints) {
                    final searchWidth =
                        searchConstraints.maxWidth < 500
                            ? searchConstraints.maxWidth
                            : 500.0;

                    return Center(
                      child: SizedBox(
                        width: searchWidth,
                        height: 38,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFE1E6EF)),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x160F172A),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: searchHint,
                              hintStyle: const TextStyle(
                                color: Color(0xFF7A8494),
                              ),
                              prefixIcon: const Icon(
                                Icons.search,
                                color: Color(0xFF697586),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              if (showSecondaryActions) ...[
                IconButton(onPressed: () {}, icon: const Icon(Icons.sync)),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.arrow_drop_down),
                  itemBuilder: (context) {
                    return const [
                      PopupMenuItem(value: '1', child: Text('Tùy chọn 1')),
                      PopupMenuItem(value: '2', child: Text('Tùy chọn 2')),
                    ];
                  },
                ),
              ],

              if (showAvatar) ...[
                const SizedBox(width: 8),
                const CircleAvatar(radius: 18, child: Text('D')),
                const SizedBox(width: 12),
              ],
            ],
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutterlearning/Responsive%20Dashboard/Model/Icons.dart';
import 'Widgets/SideMenu.dart';
import 'Widgets/TopBar.dart';

class MyDashboard extends StatefulWidget {
  final GlobalKey<ScaffoldState> drawerKey = GlobalKey();

  MyDashboard({super.key});

  @override
  State<MyDashboard> createState() => _MyDashboardState();
}

class _MyDashboardState extends State<MyDashboard> {
  bool sidebarExpanded = false;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;

        return Scaffold(
          key: widget.drawerKey,
          drawer:
              isMobile
                  ? Drawer(
                    width: 280,
                    child: SideMenu(
                      expanded: true,
                      selectedIndex: selectedIndex,
                      onItemSelected: (index) {
                        setState(() {
                          selectedIndex = index;
                        });
                        widget.drawerKey.currentState?.closeDrawer();
                      },
                    ),
                  )
                  : null,
          body: Column(
            children: [
              TopBar(
                searchHint:
                    selectedIndex < AppIcons.menuItems.length
                        ? 'Search ${AppIcons.menuItems[selectedIndex].label}'
                        : 'Search',
                onMenuPressed: () {
                  if (isMobile) {
                    widget.drawerKey.currentState?.openDrawer();
                  } else {
                    setState(() {
                      sidebarExpanded = !sidebarExpanded;
                    });
                  }
                },
              ),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!isMobile)
                      SizedBox(
                        width: sidebarExpanded ? 240 : 60,
                        child: SideMenu(
                          expanded: sidebarExpanded,
                          selectedIndex: selectedIndex,
                          onItemSelected: (index) {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        ),
                      ),
                    Expanded(
                      child:
                          selectedIndex < AppIcons.menuItems.length
                              ? AppIcons.menuItems[selectedIndex]
                                  .screenBuilder()
                              : const Center(child: Text('Không có dữ liệu')),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

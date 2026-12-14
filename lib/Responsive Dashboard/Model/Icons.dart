import 'package:flutter/material.dart';
import 'package:flutterlearning/Responsive%20Dashboard/Screens/DSDT/DSDTScreen.dart';
import 'package:flutterlearning/Responsive%20Dashboard/Screens/DSKH/DSKHScreen.dart';

// class AppIcons {
//   static const List<IconData> menuIcons = [
//     Icons.groups,
//     Icons.receipt_long,
//     Icons.payments,
//     Icons.grid_view,
//     Icons.savings,
//     Icons.store,
//     Icons.calendar_month,
//     Icons.person,
//     Icons.storage,
//     Icons.phone_android,
//     Icons.fact_check,
//   ];

//   static const List<String> menuLabels = [
//     'DSKH',
//     'DSDT',
//     'Công nợ KH',
//     'DSDP',
//     'Phiếu thu chị nợ',
//     'Mua kén',
//     'Tua',
//     'Nhân sự',
//     'Sổ nợ đầu kì',
//     'Thiết bị',
//     'Duyệt DSDT',
//   ];
// }

class AppMenuItem {
  final IconData icon;
  final String label;
  final Widget Function() screenBuilder;

  const AppMenuItem({
    required this.icon,
    required this.label,
    required this.screenBuilder,
  });
}

class AppIcons {
  static final List<AppMenuItem> menuItems = [
    AppMenuItem(
      icon: Icons.groups,
      label: 'DSKH',
      screenBuilder: DSKHScreen.new, // Replace with actual screen
    ),
    AppMenuItem(
      icon: Icons.receipt_long,
      label: 'DSDT',
      screenBuilder: DSDTScreen.new, // Replace with actual screen
    ),
    // AppMenuItem(
    //   icon: Icons.payments,
    //   label: 'Công nợ KH',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
    // AppMenuItem(
    //   icon: Icons.grid_view,
    //   label: 'DSDP',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
    // AppMenuItem(
    //   icon: Icons.savings,
    //   label: 'Phiếu thu chị nợ',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
    // AppMenuItem(
    //   icon: Icons.store,
    //   label: 'Mua kén',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
    // AppMenuItem(
    //   icon: Icons.calendar_month,
    //   label: 'Tua',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
    // AppMenuItem(
    //   icon: Icons.person,
    //   label: 'Nhân sự',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
    // AppMenuItem(
    //   icon: Icons.storage,
    //   label: 'Sổ nợ đầu kì',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
    // AppMenuItem(
    //   icon: Icons.phone_android,
    //   label: 'Thiết bị',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
    // AppMenuItem(
    //   icon: Icons.fact_check,
    //   label: 'Duyệt DSDT',
    //   screenBuilder: () => Container(), // Replace with actual screen
    // ),
  ];
}

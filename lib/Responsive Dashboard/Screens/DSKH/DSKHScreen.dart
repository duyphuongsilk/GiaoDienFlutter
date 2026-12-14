import 'package:flutter/material.dart';
import 'package:flutterlearning/Responsive%20Dashboard/Widgets/DSDUNGCHUNG/ActionBar.dart';

import '../../Config/responsive.dart';
import '../../Widgets/DSDUNGCHUNG/KhungDanhSachChiTietMobile.dart';
import '../../Widgets/DSDUNGCHUNG/ThanhDanhSachHeader.dart';
import 'Models/DSKH_Model.dart';
import 'Widgets/DSKHDetailPanel.dart';
import 'Widgets/DSKHListItem.dart';
import '../../Widgets/DSDUNGCHUNG/KhungDanhSachChiTietDesktop.dart';

class DSKHScreen extends StatefulWidget {
  const DSKHScreen({super.key});

  @override
  State<DSKHScreen> createState() => _DSKHScreenState();
}

class _DSKHScreenState extends State<DSKHScreen> {
  int selectedDSKH = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6f8),
      body: Responsive(
        mobile: _buildMobileLayout(),
        tablet: _buildLaptopLayout(),
        desktop: _buildLaptopLayout(),
      ),
    );
  }

  // ============================================================
  // LAPTOP / DESKTOP
  // ============================================================

  Widget _buildLaptopLayout() {
    return KhungDanhSachChiTietDesktop<DSKH>(
      items: DSKHS,

      selectedIndex: selectedDSKH,

      onItemSelected: (index) {
        setState(() {
          selectedDSKH = index;
        });
      },

      listHeader: ThanhDanhSachHeader(
        title: 'DSKH',
        onAdd: () {},
        onFilter: () {},
        onExpand: () {},
      ),

      itemBuilder: (context, dskh, index) {
        return DSKHListItem(
          dskh: dskh,
          selected: index == selectedDSKH,
          onTap: () {
            setState(() {
              selectedDSKH = index;
            });
          },
        );
      },

      detailBuilder: (context, dskh) {
        return DSKHDetailPanel(dskh: dskh);
      },
    );
  }

  // ============================================================
  // MOBILE
  // ============================================================

  Widget _buildMobileLayout() {
    return KhungDanhSachChiTietMobile<DSKH>(
      items: DSKHS,

      selectedIndex: selectedDSKH,

      onItemSelected: (index) {
        setState(() {
          selectedDSKH = index;
        });
      },

      detailTabTitle: (dskh) {
        return '${dskh.TEN_KH} - ${dskh.SDT}';
      },

      listHeader: _buildMobileHeader(),

      detailActionBar: _buildMobileDetailActionBar(),

      itemBuilder: (context, dskh, index, onTap) {
        return DSKHListItem(
          dskh: dskh,
          selected: index == selectedDSKH,
          onTap: onTap,
        );
      },

      detailBuilder: (context, dskh) {
        return DSKHDetailPanel(dskh: dskh, showHeader: false);
      },
    );
  }

  // ============================================================
  // MOBILE - LIST HEADER
  // ============================================================

  Widget _buildMobileHeader() {
    return ThanhDanhSachHeader(
      title: 'DSKH',

      onAdd: () {
        // TODO: Thêm khách hàng
      },

      onFilter: () {
        // TODO: Lọc khách hàng
      },

      showExpand: false,
    );
  }

  // ============================================================
  // MOBILE - DETAIL ACTION BAR
  // ============================================================

  Widget _buildMobileDetailActionBar() {
    return ActionBar(
      // ==========================================================
      // ACTION RIÊNG CỦA DSKH
      // ==========================================================
      leadingActions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.open_in_new, size: 18),
          tooltip: 'Mở rộng',
        ),

        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.arrow_circle_right_outlined, size: 16),
          label: const Text('View_Nợ 3'),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(100, 32),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
      ],

      // ==========================================================
      // ACTION CHUNG
      // ==========================================================
      previousEnabled: selectedDSKH > 0,

      nextEnabled: selectedDSKH < DSKHS.length - 1,

      onPrevious: () {
        if (selectedDSKH > 0) {
          setState(() {
            selectedDSKH--;
          });
        }
      },

      onNext: () {
        if (selectedDSKH < DSKHS.length - 1) {
          setState(() {
            selectedDSKH++;
          });
        }
      },

      onExpand: () {
        // TODO: Mở rộng Detail
      },
    );
  }
}

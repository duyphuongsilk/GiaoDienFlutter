import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterlearning/Responsive Dashboard/Dashboard.dart';
import 'package:flutterlearning/Responsive Dashboard/Screens/DSKH/Models/DSKH_Model.dart';
import 'package:flutterlearning/Responsive Dashboard/Screens/DSKH/Widgets/DSKHDetailPanel.dart';

void main() {
  test('formats customer currency and dates according to the spec', () {
    expect(formatVnd(1300000), '1.300.000 đ');
    expect(formatVnd(0), '0 đ');
    expect(formatCustomerDate(DateTime(2026, 12, 3)), '03/12/2026');
  });

  testWidgets('customer detail card is centered and capped at 700px', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1200, 800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      MaterialApp(home: DSKHDetailPanel(customer: sampleCustomers.first)),
    );
    await tester.pumpAndSettle();

    final card =
        find
            .ancestor(
              of: find.text('3.000.000 đ'),
              matching: find.byType(Container),
            )
            .first;

    expect(tester.getSize(card).width, 700);
    expect(tester.getCenter(card).dx, closeTo(600, 1));
    expect(find.text('Buôn Ol, Đắk Drô, Krông Nô, Đắk Nông'), findsOneWidget);
    expect(find.text('0972244248, 0889414789'), findsOneWidget);
  });

  testWidgets('search hint follows the selected menu item', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(MaterialApp(home: MyDashboard()));
    await tester.pumpAndSettle();

    TextField searchField() => tester.widget(find.byType(TextField));

    expect(searchField().decoration?.hintText, 'Search DSKH');

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('DSDT'));
    await tester.pumpAndSettle();

    expect(searchField().decoration?.hintText, 'Search DSDT');
    expect(tester.takeException(), isNull);
  });

  testWidgets('dashboard avoids layout overflow on mobile and desktop', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(MaterialApp(home: MyDashboard()));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(TextField)).width, 500);

    tester.view.physicalSize = const Size(320, 800);
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(TextField)).width, lessThan(500));

    expect(tester.takeException(), isNull);

    await tester.tap(find.textContaining('Phạm quốc trinh'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(800, 800);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}

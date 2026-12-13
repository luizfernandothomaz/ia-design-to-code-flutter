import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/features/home/home/home_screen.dart';
import 'package:design_to_code/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('o app abre na Home com o tema do design system', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(1440, 900);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MorentApp());

    expect(find.byType(HomeScreen), findsOneWidget);
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, 'MORENT');
    expect(app.theme, AppTheme.light);
    expect(app.debugShowCheckedModeBanner, isFalse);
  });
}

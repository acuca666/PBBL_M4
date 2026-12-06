// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:form_pendaftaran_707012400043/model/pendaftar_model.dart';
import 'package:form_pendaftaran_707012400043/navigation/app_routes.dart';

void main() {
  testWidgets('Aplikasi dapat dijalankan', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PendaftarModel(),
        child: MaterialApp(
          initialRoute: AppRoutes.beranda,
          routes: AppRoutes.daftarRoute(),
        ),
      ),
    );

    expect(find.text('Formulir'), findsWidgets);
  });
}

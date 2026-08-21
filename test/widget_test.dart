import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cinema_pulse/screens/profile_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  testWidgets('Profile screen shows user name and logout button', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: ProfileScreen(),
    ));

    expect(find.text('Nhóm 9'), findsOneWidget);
    expect(find.text('Đăng xuất'), findsOneWidget);
  });
}
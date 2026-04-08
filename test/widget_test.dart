import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nguon_nuoc_sach/main.dart';
import 'package:nguon_nuoc_sach/session.dart';

void main() {
  tearDown(() {
    sessionUsername.value = null;
  });

  testWidgets('Onboarding -> phone auth -> verify -> home', (WidgetTester tester) async {
    await tester.pumpWidget(const NguonNuocApp());
    await tester.pump();
    expect(find.byKey(const Key('btn_onboarding_next')), findsOneWidget);

    await tester.tap(find.byKey(const Key('btn_onboarding_next')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('btn_onboarding_next')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('btn_onboarding_next')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('field_phone')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('field_phone')), '0123344667');
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    await tester.tap(find.byKey(const Key('btn_request_otp')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('field_otp')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('field_otp')), '1234');
    await tester.tap(find.byKey(const Key('btn_verify')));
    await tester.pumpAndSettle();

    expect(find.text('Tìm nước sạch'), findsWidgets);
    expect(find.text('Xin chào, Ngân'), findsOneWidget);
  });
}

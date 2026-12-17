import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kopi_nusantara/main.dart';

void main() {
  testWidgets('Kopi Nusantara smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const KopiApp());

    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

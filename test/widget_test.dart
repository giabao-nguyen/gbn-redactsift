import 'package:flutter_test/flutter_test.dart';
import 'package:gbn_redactsift/app/app.dart';

void main() {
  testWidgets('shows the initial text-redaction application shell', (
    tester,
  ) async {
    await tester.pumpWidget(const GbnRedactSiftApp());
    await tester.pumpAndSettle();

    expect(find.text('GBN RedactSift'), findsOneWidget);
    expect(find.text('Text redaction'), findsOneWidget);
    expect(find.text('Processed locally'), findsOneWidget);
    expect(find.text('Text to review'), findsOneWidget);
  });

  testWidgets('switches from text redaction to image redaction', (
    tester,
  ) async {
    await tester.pumpWidget(const GbnRedactSiftApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Image'));
    await tester.pumpAndSettle();

    expect(find.text('Image redaction'), findsOneWidget);
  });
}

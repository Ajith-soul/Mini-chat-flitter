import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat/main.dart';
import 'package:mini_chat/message_bubble.dart';

void main() {
  testWidgets('Translation is independent and survives a theme change', (
    tester,
  ) async {
    await tester.pumpWidget(const MiniChat());
    expect(find.byType(MessageBubble), findsNWidgets(5));
    await tester.tap(find.text('Translate').first);
    await tester.pumpAndSettle();
    expect(find.text('అవును, నేను 10 గంటలకు అక్కడ ఉంటాను.'), findsOneWidget);
    expect(find.text('Translate'), findsNWidgets(4));
    await tester.tap(find.byTooltip('Dark mode'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Light mode'), findsOneWidget);
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Yes, I will be there at 10.'), findsOneWidget);
  });

  testWidgets('Reject blanks, clear sent text and scroll back to newest', (
    tester,
  ) async {
    await tester.pumpWidget(const MiniChat());
    final field = find.byType(TextField);
    for (final blank in ['', '   ']) {
      await tester.enterText(field, blank);
      await tester.tap(find.text('Send'));
      await tester.pumpAndSettle();
      expect(find.byType(MessageBubble), findsNWidgets(5));
    }
    for (int i = 0; i < 8; i++) {
      await tester.enterText(field, 'Hello $i');
      await tester.tap(find.text('Send'));
      await tester.pumpAndSettle();
    }
    await tester.drag(find.byType(ListView), const Offset(0, 600));
    await tester.pumpAndSettle();
    final scroll = tester.widget<ListView>(find.byType(ListView)).controller!;
    expect(scroll.offset, greaterThan(0));
    await tester.enterText(field, '  Latest  ');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    expect(scroll.offset, 0);
    expect(tester.getCenter(find.text('Latest')).dx, greaterThan(400));
  });
}

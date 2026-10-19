import 'package:flutter_test/flutter_test.dart';
import 'package:chat_app/app.dart';

void main() {
  testWidgets('Application launches with Chats screen as initial destination', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ChatApp());
    await tester.pumpAndSettle();

    expect(find.text('Chats'), findsWidgets);
    expect(find.text('Calls'), findsOneWidget);
    expect(find.text('Updates'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}

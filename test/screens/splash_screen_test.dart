import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spendicount/screens/splash_screen.dart';
import 'package:spendicount/screens/home_screen.dart';

void main() {
  Widget createSplashScreen() {
    return const MaterialApp(
      home: SplashScreen(),
    );
  }

  group('SplashScreen', () {
    testWidgets('displays app name', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      expect(find.text('Spendicount'), findsOneWidget);
    });

    testWidgets('displays wallet icon', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      expect(find.byIcon(Icons.account_balance_wallet), findsOneWidget);
    });

    testWidgets('has deepPurple background', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
      expect(scaffold.backgroundColor, Colors.deepPurple);
    });

    testWidgets('icon is white and sized 100', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      final icon = tester.widget<Icon>(find.byIcon(Icons.account_balance_wallet));
      expect(icon.color, Colors.white);
      expect(icon.size, 100);
    });

    testWidgets('app name text is white and bold', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      final text = tester.widget<Text>(find.text('Spendicount'));
      expect(text.style?.color, Colors.white);
      expect(text.style?.fontWeight, FontWeight.bold);
    });

    testWidgets('navigates to HomeScreen after 2 seconds', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      // Still on splash screen before timer completes
      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(HomeScreen), findsNothing);

      // Advance past the 2-second delay and let navigation complete
      await tester.pumpAndSettle(const Duration(seconds: 3));

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(SplashScreen), findsNothing);
    });

    testWidgets('does not navigate before 2 seconds', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      // Advance only 1 second
      await tester.pump(const Duration(seconds: 1));

      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(HomeScreen), findsNothing);
    });

    testWidgets('content is centered', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      expect(find.byType(Center), findsOneWidget);
    });

    testWidgets('icon and text are in a column', (tester) async {
      await tester.pumpWidget(createSplashScreen());

      final column = tester.widget<Column>(find.byType(Column));
      expect(column.mainAxisAlignment, MainAxisAlignment.center);
    });
  });
}

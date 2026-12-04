
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_wise/main.dart';

void main() {
  testWidgets('WeatherWise app starts successfully',
          (WidgetTester tester) async {
        await tester.pumpWidget(const WeatherWiseApp());

        expect(find.byType(WeatherWiseApp), findsOneWidget);
        expect(find.text('Weather'), findsOneWidget);
        expect(find.text('Search'), findsOneWidget);
      });
}

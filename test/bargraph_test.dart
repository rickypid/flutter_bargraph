import 'package:flutter_bargraph/flutter_bargraph.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(double value) => MaterialApp(
  home: Center(
    child: SizedBox(
      width: 200,
      height: 600,
      child: BarGraph(
        value: value,
        indicatorSpacing: BarGraphIndicatorSpacing.spaceBetween,
      ),
    ),
  ),
);

double? _progress(WidgetTester tester) => tester
    .widget<FractionallySizedBox>(find.byType(FractionallySizedBox))
    .widthFactor;

void main() {
  testWidgets('The bar follows the value', (tester) async {
    await tester.pumpWidget(_app(25));
    await tester.pumpAndSettle();
    expect(_progress(tester), closeTo(0.25, 0.001));

    await tester.pumpWidget(_app(75));
    await tester.pumpAndSettle();
    expect(_progress(tester), closeTo(0.75, 0.001));
  });

  test('The value must be between min and max', () {
    expect(() => BarGraph(value: -1), throwsAssertionError);
    expect(() => BarGraph(value: 101), throwsAssertionError);
  });
}

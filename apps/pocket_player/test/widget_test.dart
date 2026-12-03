import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_player/main.dart';

void main() {
  testWidgets('renders the Pocket Player library scaffold', (tester) async {
    await tester.pumpWidget(const PocketPlayerApp());
    expect(find.text('POCKET PLAYER'), findsOneWidget);
    expect(find.text('Your library'), findsOneWidget);
    expect(find.text('Recently played'), findsOneWidget);
    expect(find.text('Midnight City'), findsNWidgets(2));
  });
}

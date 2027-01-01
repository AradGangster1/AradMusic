import 'package:arad_music/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App renders AradMusic foundation placeholder', (tester) async {
    await tester.pumpWidget(const AradMusicApp());
    expect(find.text('AradMusic'), findsOneWidget);
    expect(find.text('Phase 0 Foundation Ready'), findsOneWidget);
  });
}

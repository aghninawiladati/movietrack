
import 'package:flutter_test/flutter_test.dart';
import 'package:movie_track/main.dart';

void main() {
  testWidgets('MovieTrack berhasil ditampilkan', (WidgetTester tester) async {
    await tester.pumpWidget(const MovieTrackApp());

    expect(find.text('MovieTrack'), findsOneWidget);
    expect(find.text('Halo, Movie Lovers! 🍿'), findsOneWidget);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marry_me/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Wedding invitation cover renders and opens', (WidgetTester tester) async {
    await tester.pumpWidget(const MarryMeApp());

    expect(find.text('THE WEDDING INVITATION'), findsOneWidget);
    expect(find.text('BUKA UNDANGAN'), findsOneWidget);

    await tester.tap(find.text('BUKA UNDANGAN'));
    await tester.pump(const Duration(milliseconds: 900));

    expect(find.text('WE ARE GETTING MARRIED'), findsOneWidget);
  });
}

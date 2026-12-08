import 'package:material_ui/material_ui.dart';
import 'pages/wedding_invitation_page.dart';
import 'theme/wedding_theme.dart';

void main() {
  runApp(const MarryMeApp());
}

class MarryMeApp extends StatelessWidget {
  const MarryMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Wedding of Wiwiek & Yustian',
      debugShowCheckedModeBanner: false,
      theme: buildWeddingTheme(),
      home: const WeddingInvitationPage(),
    );
  }
}

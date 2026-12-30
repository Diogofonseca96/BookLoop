import 'package:material_ui/material_ui.dart';

import 'ecras/ecra_boas_vindas.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'BookLoop',
      home: EcraBoasVindas(),
    );
  }
}

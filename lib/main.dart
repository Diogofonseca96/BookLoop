import 'package:material_ui/material_ui.dart';

import 'ecras/ecra_boas_vindas.dart';
import 'tema/tema.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookLoop',
      theme: temaFloresta,
      home: const EcraBoasVindas(),
    );
  }
}
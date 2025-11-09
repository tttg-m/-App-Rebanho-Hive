import 'package:flutter/material.dart';
import 'data/datasource/ovelha_hive.dart';
import 'ui/list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Inicializo o Hive antes de subir o app (init + adapter + openBox) :contentReference[oaicite:1]{index=1}
  await OvelhaHiveDataSource.init();
  runApp(const RebanhoApp());
}

class RebanhoApp extends StatelessWidget {
  const RebanhoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rebanho • Hive',
      debugShowCheckedModeBanner: false,
      // Uso Material 3 conforme requisito do desafio :contentReference[oaicite:2]{index=2}
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2E7D32),
      ),
      home:
          const ListPage(), // Lista inicial ordenada por RFID :contentReference[oaicite:3]{index=3}
    );
  }
}

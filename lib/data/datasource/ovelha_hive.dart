import 'package:hive_flutter/hive_flutter.dart';
import '../../models/ovelha.dart';

class OvelhaHiveDataSource {
  // Nome da box do rebanho (usei String como key = RFID) :contentReference[oaicite:7]{index=7}
  static const boxName = 'ovelhas';
  static Box<Ovelha>? _box;

  // Faço toda a configuração do Hive aqui (init + register + open) :contentReference[oaicite:8]{index=8}
  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(OvelhaAdapter());
    }
    _box ??= await Hive.openBox<Ovelha>(boxName);
  }

  static Box<Ovelha> get box {
    final b = _box;
    if (b == null) {
      throw StateError('Chame OvelhaHiveDataSource.init() antes de usar a box');
    }
    return b;
  }
}

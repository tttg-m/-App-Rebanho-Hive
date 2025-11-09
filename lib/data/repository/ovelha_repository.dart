import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/ovelha.dart';
import '../datasource/ovelha_hive.dart';

class OvelhaRepository {
  final Box<Ovelha> _box;
  OvelhaRepository() : _box = OvelhaHiveDataSource.box;

  // Upsert usando RFID como key (put(key,value)) conforme requisito :contentReference[oaicite:9]{index=9}
  Future<void> upsert(Ovelha o) async => _box.put(o.rfidOvelha, o);

  // Listenable da box pra UI reativa via ValueListenableBuilder :contentReference[oaicite:10]{index=10}
  ValueListenable<Box<Ovelha>> listenable() => _box.listenable();

  // Eu ordeno por RFID toda vez que a lista rebuilda :contentReference[oaicite:11]{index=11}
  Iterable<Ovelha> allSortedByRfid() {
    final values = _box.values.toList();
    values.sort((a, b) => a.rfidOvelha.compareTo(b.rfidOvelha));
    return values;
    // (Sem exclusão: não exponho nenhuma ação de delete)
  }

  Ovelha? getByKey(String rfid) => _box.get(rfid);
}

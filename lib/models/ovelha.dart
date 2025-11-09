import 'package:hive/hive.dart';

// Eu optei por adapter manual (sem build_runner) como o enunciado sugere :contentReference[oaicite:4]{index=4}
@HiveType(typeId: 0) // typeId único deste app
class Ovelha {
  @HiveField(0)
  final String rfidOvelha; // chave na box (String) :contentReference[oaicite:5]{index=5}

  @HiveField(1)
  final String racaOvelha; // Santa Inês | Dorper | Texel

  @HiveField(2)
  final int idadeOvelha; // anos

  @HiveField(3)
  final bool indVacinada; // switch on/off

  const Ovelha({
    required this.rfidOvelha,
    required this.racaOvelha,
    required this.idadeOvelha,
    required this.indVacinada,
  });

  Ovelha copyWith({
    String? rfidOvelha,
    String? racaOvelha,
    int? idadeOvelha,
    bool? indVacinada,
  }) {
    return Ovelha(
      rfidOvelha: rfidOvelha ?? this.rfidOvelha,
      racaOvelha: racaOvelha ?? this.racaOvelha,
      idadeOvelha: idadeOvelha ?? this.idadeOvelha,
      indVacinada: indVacinada ?? this.indVacinada,
    );
  }
}

/// Adapter MANUAL (ordem de read/write consistente) :contentReference[oaicite:6]{index=6}
class OvelhaAdapter extends TypeAdapter<Ovelha> {
  @override
  final int typeId = 0;

  @override
  Ovelha read(BinaryReader reader) {
    final rfid = reader.readString();
    final raca = reader.readString();
    final idade = reader.readInt();
    final vacinada = reader.readBool();
    return Ovelha(
      rfidOvelha: rfid,
      racaOvelha: raca,
      idadeOvelha: idade,
      indVacinada: vacinada,
    );
  }

  @override
  void write(BinaryWriter writer, Ovelha obj) {
    writer.writeString(obj.rfidOvelha);
    writer.writeString(obj.racaOvelha);
    writer.writeInt(obj.idadeOvelha);
    writer.writeBool(obj.indVacinada);
  }
}

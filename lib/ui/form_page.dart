import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/repository/ovelha_repository.dart';
import '../models/ovelha.dart';

class FormPage extends StatefulWidget {
  final Ovelha? existing;
  const FormPage({super.key, this.existing});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _rfidCtl = TextEditingController();
  final _idadeCtl = TextEditingController();

  // Eu deixo as raças como checkboxes exclusivos (só uma marcada) :contentReference[oaicite:15]{index=15}
  static const racas = ['Santa Inês', 'Dorper', 'Texel'];
  String? _racaSelecionada;
  bool _vacinada = false;

  final _repo = OvelhaRepository();

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      _rfidCtl.text = e.rfidOvelha;
      _racaSelecionada = e.racaOvelha;
      _idadeCtl.text = e.idadeOvelha.toString();
      _vacinada = e.indVacinada;
    }
  }

  @override
  void dispose() {
    _rfidCtl.dispose();
    _idadeCtl.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    if (_formKey.currentState?.validate() != true) return;

    final novo = Ovelha(
      rfidOvelha: _rfidCtl.text,
      racaOvelha: _racaSelecionada!,
      idadeOvelha: int.parse(_idadeCtl.text),
      indVacinada: _vacinada,
    );

    // Upsert e retorno pra lista (Navigator.pop) conforme o fluxo pedido :contentReference[oaicite:16]{index=16}
    await _repo.upsert(novo);
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar ovelha' : 'Adicionar ovelha'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _rfidCtl,
              decoration: const InputDecoration(
                labelText: 'RFID (999-000000000000)',
                hintText: '123-000000000000',
                border: OutlineInputBorder(),
              ),
              // Máscara manual do RFID (sem pacote externo) :contentReference[oaicite:17]{index=17}
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
                RfidFormatter(),
              ],
              keyboardType: TextInputType.number,
              validator: (v) {
                final text = v?.trim() ?? '';
                if (text.isEmpty) return 'Informe o RFID';
                if (!RfidFormatter.isValid(text))
                  return 'Formato inválido (999-000000000000)';
                return null;
              },
              readOnly: isEdit, // RFID é a chave da box; não altero na edição
            ),
            const SizedBox(height: 16),
            const Text('Raça'),
            ...racas.map((r) {
              return CheckboxListTile(
                title: Text(r),
                value: _racaSelecionada == r,
                onChanged: (_) {
                  // Exclusividade: ao tocar em uma, seto ela como selecionada
                  setState(
                    () => _racaSelecionada = r,
                  ); // :contentReference[oaicite:18]{index=18}
                },
              );
            }),
            if (_racaSelecionada == null)
              const Padding(
                padding: EdgeInsets.only(left: 16, bottom: 8),
                child: Text(
                  'Selecione uma raça',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            TextFormField(
              controller: _idadeCtl,
              decoration: const InputDecoration(
                labelText: 'Idade (anos)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (v) {
                if (v == null || v.isEmpty) return 'Informe a idade';
                final n = int.tryParse(v);
                if (n == null) return 'Número inválido';
                if (n < 0)
                  return 'Idade não pode ser negativa'; // validação ≥ 0 :contentReference[oaicite:19]{index=19}
                return null;
              },
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              title: const Text('Vacinada'),
              value: _vacinada,
              onChanged: (v) => setState(
                () => _vacinada = v,
              ), // apenas liga/desliga :contentReference[oaicite:20]{index=20}
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                // Também valido a seleção de raça
                if (_racaSelecionada == null) setState(() {});
                if (_formKey.currentState?.validate() == true &&
                    _racaSelecionada != null) {
                  _salvar();
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Formatter manual do RFID (máscara 999-000000000000) :contentReference[oaicite:21]{index=21}
class RfidFormatter extends TextInputFormatter {
  static final _digits = RegExp(r'\d');

  static bool isValid(String input) =>
      RegExp(r'^\d{3}-\d{15}$').hasMatch(input);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Eu removo tudo que não for dígito e re-injeto o hífen na posição 3
    final raw = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    final buf = StringBuffer();
    for (var i = 0; i < raw.length && i < 18; i++) {
      if (i == 3) buf.write('-');
      buf.write(raw[i]);
    }
    final text = buf.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

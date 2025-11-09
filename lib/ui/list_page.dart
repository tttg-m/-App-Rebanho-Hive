import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../data/repository/ovelha_repository.dart';
import '../models/ovelha.dart';
import 'form_page.dart';
import 'package:flutter/services.dart'; // <- precisa pra usar SystemNavigator.pop()

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  late final OvelhaRepository repo;

  @override
  void initState() {
    super.initState();
    repo = OvelhaRepository();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rebanho • Hive')),
      // Uso listenable() pra reconstruir a lista a cada alteração (reativo) :contentReference[oaicite:12]{index=12}
      body: ValueListenableBuilder(
        valueListenable: repo.listenable(),
        builder: (context, Box<Ovelha> _, __) {
          final items = repo.allSortedByRfid().toList();
          if (items.isEmpty) {
            return const Center(child: Text('Nenhuma ovelha cadastrada'));
          }
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, i) {
              final o = items[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(o.rfidOvelha),
                  subtitle: Text(
                    '${o.racaOvelha} • ${o.idadeOvelha} ano(s) • ${o.indVacinada ? "Vacinada" : "Não vacinada"}',
                  ),
                  // Só edição (sem exclusão), como pede o enunciado :contentReference[oaicite:13]{index=13}
                  trailing: TextButton(
                    child: const Text('Editar'),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FormPage(existing: o),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormPage()),
          );
        },
        label: const Text('Adicionar'),
        icon: const Icon(Icons.add),
      ),
      // Botão fixo de fechar app no rodapé, conforme requisito :contentReference[oaicite:14]{index=14}
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: SizedBox(
            height: 48,
            child: FilledButton.tonal(
              onPressed: () => SystemNavigator.pop(),
              child: const Text('Fechar aplicativo'),
            ),
          ),
        ),
      ),
    );
  }
}

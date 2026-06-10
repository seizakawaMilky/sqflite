import 'package:flutter/material.dart';

import '../models/lancamento.dart';

import '../repositories/lancamento_repository.dart';

import '../screens/lancamento_form_screen.dart';

import '../widgets/filtro_tipo.dart';
import '../widgets/lancamento_tile.dart';
import '../widgets/saldo_card.dart';

class HomeScreen extends StatefulWidget {
  final LancamentoRepository repository;

  const HomeScreen({
    super.key,
    required this.repository,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String filtro = 'todos';

  double saldo = 0;

  @override
  void initState() {
    super.initState();

    carregarSaldo();
  }

  Future<void> carregarSaldo() async {
    final valor = await widget.repository.getSaldoTotal();

    setState(() {
      saldo = valor;
    });
  }

  bool mostrarLancamento(Lancamento l) {
    if (filtro == 'todos') {
      return true;
    }

    return l.tipo == filtro;
  }

  Future<void> excluirLancamento(
    Lancamento lancamento,
  ) async {
    final confirmar = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir lançamento'),

          content: const Text(
            'Deseja realmente excluir este lançamento?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },

              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },

              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (confirmar == true) {
      await widget.repository.remove(lancamento);

      carregarSaldo();
    }
  }

  Future<void> abrirFormulario() async {
    await Navigator.push(
      context,

      MaterialPageRoute(
        builder: (_) {
          return LancamentoFormScreen(
            repository: widget.repository,
          );
        },
      ),
    );

    carregarSaldo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Controle Financeiro',
        ),

        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: abrirFormulario,

        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),

            child: SaldoCard(
              saldo: saldo,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),

            child: FiltroTipo(
              filtroSelecionado: filtro,

              onFiltroChanged: (novoFiltro) {
                setState(() {
                  filtro = novoFiltro;
                });
              },
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: StreamBuilder<List<Lancamento>>(
              stream: widget.repository.watchAll(),

              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final lista = snapshot.data!
                    .where(mostrarLancamento)
                    .toList();

                if (lista.isEmpty) {
                  return const Center(
                    child: Text(
                      'Nenhum lançamento cadastrado',
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: lista.length,

                  itemBuilder: (context, index) {
                    final lancamento = lista[index];

                    return LancamentoTile(
                      lancamento: lancamento,

                      onDelete: () {
                        excluirLancamento(
                          lancamento,
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
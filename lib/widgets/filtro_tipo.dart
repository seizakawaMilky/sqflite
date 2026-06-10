import 'package:flutter/material.dart';

class FiltroTipo extends StatelessWidget {
  final String filtroSelecionado;

  final Function(String) onFiltroChanged;

  const FiltroTipo({
    super.key,
    required this.filtroSelecionado,
    required this.onFiltroChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceEvenly,

      children: [
        FilterChip(
          label: const Text('Todos'),

          selected:
              filtroSelecionado == 'todos',

          onSelected: (_) {
            onFiltroChanged('todos');
          },
        ),

        FilterChip(
          label: const Text('Receitas'),

          selected:
              filtroSelecionado == 'receita',

          onSelected: (_) {
            onFiltroChanged('receita');
          },
        ),

        FilterChip(
          label: const Text('Despesas'),

          selected:
              filtroSelecionado == 'despesa',

          onSelected: (_) {
            onFiltroChanged('despesa');
          },
        ),
      ],
    );
  }
}
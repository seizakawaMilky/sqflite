import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/lancamento.dart';

class LancamentoTile extends StatelessWidget {
  final Lancamento lancamento;

  final VoidCallback onDelete;

  const LancamentoTile({
    super.key,
    required this.lancamento,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isReceita =
        lancamento.tipo == 'receita';

    return Card(
      elevation: 3,

      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),

        leading: CircleAvatar(
          backgroundColor:
              isReceita
                  ? Colors.green
                  : Colors.red,

          child: Icon(
            isReceita
                ? Icons.arrow_downward
                : Icons.arrow_upward,

            color: Colors.white,
          ),
        ),

        title: Text(
          lancamento.descricao,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),

          child: Text(
            DateFormat(
              'dd/MM/yyyy',
            ).format(
              DateTime.parse(
                lancamento.data,
              ),
            ),
          ),
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            Text(
              'R\$ ${lancamento.valor.toStringAsFixed(2)}',

              style: TextStyle(
                fontWeight: FontWeight.bold,

                color:
                    isReceita
                        ? Colors.green
                        : Colors.red,
              ),
            ),

            const SizedBox(width: 8),

            IconButton(
              icon: const Icon(
                Icons.delete,
              ),

              color: Colors.red,

              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
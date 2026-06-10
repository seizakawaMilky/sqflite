import 'package:flutter/material.dart';

class SaldoCard extends StatelessWidget {
  final double saldo;

  const SaldoCard({
    super.key,
    required this.saldo,
  });

  @override
  Widget build(BuildContext context) {
    final positivo = saldo >= 0;

    return Card(
      elevation: 4,

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Text(
              'Saldo Total',
              style: TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'R\$ ${saldo.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color:
                    positivo
                        ? Colors.green
                        : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../models/lancamento.dart';

import '../repositories/lancamento_repository.dart';

class LancamentoFormScreen extends StatefulWidget {
  final LancamentoRepository repository;

  const LancamentoFormScreen({
    super.key,
    required this.repository,
  });

  @override
  State<LancamentoFormScreen> createState() =>
      _LancamentoFormScreenState();
}

class _LancamentoFormScreenState
    extends State<LancamentoFormScreen> {
  final formKey = GlobalKey<FormState>();

  final descricaoController =
      TextEditingController();

  final valorController =
      TextEditingController();

  String tipo = 'receita';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Novo Lançamento',
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: formKey,

          child: Column(
            children: [
              TextFormField(
                controller: descricaoController,

                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Informe a descrição';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: valorController,

                keyboardType:
                    const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                decoration: const InputDecoration(
                  labelText: 'Valor',
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Informe o valor';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: tipo,

                decoration: const InputDecoration(
                  labelText: 'Tipo',
                  border: OutlineInputBorder(),
                ),

                items: const [
                  DropdownMenuItem(
                    value: 'receita',
                    child: Text('Receita'),
                  ),

                  DropdownMenuItem(
                    value: 'despesa',
                    child: Text('Despesa'),
                  ),
                ],

                onChanged: (value) {
                  setState(() {
                    tipo = value!;
                  });
                },
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: salvar,

                  child: const Text('Salvar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> salvar() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final lancamento = Lancamento(
      descricao: descricaoController.text,

      valor: double.parse(
        valorController.text,
      ),

      tipo: tipo,

      data: DateTime.now().toIso8601String(),

      categoriaId: 1,
    );

    await widget.repository.save(lancamento);

    if (mounted) {
      Navigator.pop(context);
    }
  }
}
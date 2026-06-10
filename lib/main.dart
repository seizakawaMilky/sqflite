import 'package:flutter/material.dart';

import 'database/app_database.dart';

import 'models/categoria.dart';

import 'repositories/lancamento_repository.dart';

import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = await $FloorAppDatabase
      .databaseBuilder('controle_financeiro.db')
      .build();


  final categorias =
      await database.categoriaDao.findAll();

  if (categorias.isEmpty) {
    await database.categoriaDao.insertCategoria(
      Categoria(nome: 'Geral'),
    );
  }

  final repository = LancamentoRepository(
    database.lancamentoDao,
  );

  runApp(
    MyApp(
      repository: repository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final LancamentoRepository repository;

  const MyApp({
    super.key,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Controle Financeiro',

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),

      home: HomeScreen(
        repository: repository,
      ),
    );
  }
}
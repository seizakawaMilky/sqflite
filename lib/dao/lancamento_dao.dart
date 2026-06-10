import 'package:floor/floor.dart';

import '../models/lancamento.dart';

@dao
abstract class LancamentoDao {

  @Query('SELECT * FROM lancamentos ORDER BY data DESC')
  Future<List<Lancamento>> findAll();


  @Query('SELECT * FROM lancamentos ORDER BY data DESC')
  Stream<List<Lancamento>> watchAll();


  @Query(
    'SELECT * FROM lancamentos WHERE tipo = :tipo ORDER BY data DESC',
  )
  Future<List<Lancamento>> findByTipo(String tipo);


  @insert
  Future<int> insertLancamento(Lancamento lancamento);


  @update
  Future<void> updateLancamento(Lancamento lancamento);


  @delete
  Future<void> deleteLancamento(Lancamento lancamento);


  @Query('''
    SELECT 
      COALESCE(
        SUM(
          CASE 
            WHEN tipo = 'receita' THEN valor
            ELSE -valor
          END
        ),
      0)
    FROM lancamentos
  ''')
  Future<double?> calcularSaldo();
}
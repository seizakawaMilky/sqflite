import 'package:floor/floor.dart';

import '../models/categoria.dart';

@dao
abstract class CategoriaDao {
  @Query('SELECT * FROM categorias ORDER BY nome ASC')
  Future<List<Categoria>> findAll();

  @insert
  Future<int> insertCategoria(Categoria categoria);

  @update
  Future<void> updateCategoria(Categoria categoria);

  @delete
  Future<void> deleteCategoria(Categoria categoria);
}
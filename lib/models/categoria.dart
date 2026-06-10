import 'package:floor/floor.dart';

@Entity(tableName: 'categorias')
class Categoria {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String nome;

  Categoria({
    this.id,
    required this.nome,
  });
}
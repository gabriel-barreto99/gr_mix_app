import '../database/app_database.dart';
import '../models/contato.dart';

class ContatoRepository{
  Future<int> inserir (Contato contato) async {
    final db = await AppDatabase.instance.database;
    return await db.insert('contatos', contato.toMap());
  }

  Future<List<Contato>> listar() async {
    final db = await AppDatabase.instance.database;
    final resultado = await db.query('contatos', orderBy: 'nome');
    return resultado.map(Contato.fromMap).toList();
  }

  Future<int> atualizar(Contato contato) async {
    final db = await AppDatabase.instance.database;
    return await db.update(
      'contatos',
      contato.toMap(),
      where: 'id = ?',
      whereArgs: [contato.id],
    );
  }

  Future<int> excluir(int id) async {
    final db = await AppDatabase.instance.database;
    return await db.delete(
      'contatos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
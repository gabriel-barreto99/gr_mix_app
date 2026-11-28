import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Gerencia a conexão com o banco SQLite do app GR-mix.
///
/// Usa o padrão Singleton: existe uma única instância em todo o app,
/// acessada por [AppDatabase.instance].
class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();

  /// Conexão aberta com o banco. Fica nula até o primeiro acesso
  /// e é reaproveitada nos acessos seguintes.
  static Database? _database;

  AppDatabase._init();
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _abrirBanco('gr_mix.db');
    return _database!;
  }

  Future<Database> _abrirBanco(String nomeArquivo) async {
    final caminho = join(await getDatabasesPath(), nomeArquivo);

    return await openDatabase(
      caminho,
      version: 1,
      onCreate: _criarTabelas,
    );
  }

  /// Cria a estrutura inicial do banco.
  Future<void> _criarTabelas(Database db, int version) async {
    await db.execute('''
      CREATE TABLE contatos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        telefone TEXT NOT NULL,
        email TEXT,
        endereco TEXT,
        tipo TEXT NOT NULL
      )
    ''');
  }
}
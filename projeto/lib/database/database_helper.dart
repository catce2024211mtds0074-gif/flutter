import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:projeto/models/contato_model.dart';
import 'package:projeto/models/pet_model.dart';
import 'package:projeto/models/usuario_model.dart';

class DatabaseHelper {
  static const _databaseName = "AppDatabase.db";
  static const _databaseVersion = 3;

  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
          CREATE TABLE usuarios (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            email TEXT NOT NULL UNIQUE,
            senha TEXT NOT NULL
          )
          ''');

    await db.execute('''
          CREATE TABLE contatos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT NOT NULL,
            email TEXT NOT NULL,
            latitude REAL NOT NULL,
            longitude REAL NOT NULL
          )
          ''');
    
    await db.execute('''
          CREATE TABLE pets (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT NOT NULL,
            cor TEXT NOT NULL,
            idade INTEGER NOT NULL,
            tutor_id INTEGER NOT NULL,
            FOREIGN KEY (tutor_id) REFERENCES contatos (id) ON DELETE CASCADE
          )
          ''');
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE contatos ADD COLUMN latitude REAL NOT NULL DEFAULT 0');
      await db.execute('ALTER TABLE contatos ADD COLUMN longitude REAL NOT NULL DEFAULT 0');
    }
    if (oldVersion < 3) {
      await db.execute('''
            CREATE TABLE pets (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              nome TEXT NOT NULL,
              cor TEXT NOT NULL,
              idade INTEGER NOT NULL,
              tutor_id INTEGER NOT NULL,
              FOREIGN KEY (tutor_id) REFERENCES contatos (id) ON DELETE CASCADE
            )
            ''');
    }
  }

  
  Future<int> inserirUsuario(UsuarioModel usuario) async {
    Database db = await instance.database;
    return await db.insert('usuarios', usuario.toMap());
  }

  Future<UsuarioModel?> getUsuario(String email, String senha) async {
    Database db = await instance.database;
    List<Map<String, dynamic>> maps = await db.query('usuarios',
        where: 'email = ? AND senha = ?', whereArgs: [email, senha]);
    if (maps.isNotEmpty) {
      return UsuarioModel.fromMap(maps.first);
    }
    return null;
  }


  Future<int> inserirContato(ContatoModel contato) async {
    Database db = await instance.database;
    return await db.insert('contatos', contato.toMap());
  }

  Future<List<ContatoModel>> getTodosContatos() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query('contatos');
    return List.generate(maps.length, (i) {
      return ContatoModel.fromMap(maps[i]);
    });
  }

  Future<int> atualizarContato(ContatoModel contato) async {
    Database db = await instance.database;
    return await db.update('contatos', contato.toMap(), where: 'id = ?', whereArgs: [contato.id]);
  }

  Future<int> deletarContato(int id) async {
    Database db = await instance.database;
    return await db.delete('contatos', where: 'id = ?', whereArgs: [id]);
  }

  
  Future<int> inserirPet(PetModel pet) async {
    Database db = await instance.database;
    return await db.insert('pets', pet.toMap());
  }

  Future<List<PetModel>> getPetsDoTutor(int tutorId) async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'pets',
      where: 'tutor_id = ?',
      whereArgs: [tutorId],
    );
    return List.generate(maps.length, (i) {
      return PetModel.fromMap(maps[i]);
    });
  }

  Future<int> atualizarPet(PetModel pet) async {
    Database db = await instance.database;
    return await db.update('pets', pet.toMap(), where: 'id = ?', whereArgs: [pet.id]);
  }

  Future<int> deletarPet(int id) async {
    Database db = await instance.database;
    return await db.delete('pets', where: 'id = ?', whereArgs: [id]);
  }

  
  Future<List<PetModel>> getTodosOsPets() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query('pets');
    return List.generate(maps.length, (i) {
      return PetModel.fromMap(maps[i]);
    });
  }
}

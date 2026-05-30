import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:expensetrackerapp/features/transaction/models/alarm_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB('expense_tracker.db');

    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE transactions(
      id TEXT PRIMARY KEY,
      date TEXT,
      name TEXT,
      amount INT NOT NULL,
      category TEXT NOT NULL,
      type TEXT NOT NULL,
      firstImage TEXT,
      secondImage TEXT
      )''');
    await db.execute('''CREATE TABLE alarms(
    id TEXT PRIMARY KEY,
    category TEXT,
    description TEXT,
    date TEXT,
    audioPath TEXT,
    isActive INTEGER
    )''');
  }

  Future<void> insertTransaction(TransactionModel transaction) async {
    final db = await instance.database;
    await db.insert('transactions', transaction.toMap());
  }

  Future<void> insertAlarm(AlarmModel alarm) async {
    final db = await instance.database;
    await db.insert('alarms', alarm.toMap());
  }

  Future<List<Map<String, Object?>>> loadTransaction() async {
    final db = await instance.database;
    final load = await db.query('transactions');

    return load;
  }

    Future<List<Map<String, Object?>>> loadAlarm() async {
    final db = await instance.database;
    final load = await db.query('alarms');

    return load;
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    final db = await instance.database;
    await db.update(
      "transactions",
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }
    Future<void> updateAlarm(AlarmModel alarm) async {
    final db = await instance.database;
    await db.update(
      "alarms",
      alarm.toMap(),
      where: 'id = ?',
      whereArgs: [alarm.id],
    );
  }
  Future<void> deleteTransaction(int id) async {
    final db = await instance.database;
    await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }

    Future<void> deleteAlarm(int id) async {
    final db = await instance.database;
    await db.delete('alarms', where: 'id = ?', whereArgs: [id]);
  }
}

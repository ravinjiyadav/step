import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:step_app/utilities/common_method.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  static const tableName = "StepRecord";
  static const _databaseName = "MyDatabase.db";

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }


  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE $tableName (
            recordId TEXT PRIMARY KEY,
            date TEXT,
            startSteps TEXT,
            endSteps TEXT,
            steps TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertRecord(Map<String, dynamic> record) async {
    Database db = await database;
    return await db.insert(tableName, record);
  }

  Future<List<Map<String, dynamic>>> getAllRecords() async {
    Database db = await database;
    return await db.query(tableName);
  }

  Future<List<Map<String, dynamic>>> getRecordsForToday() async {
    Database db = await database;
    String date = CommonMethod.getDateFromDateTimeNow(DateTime.now());
    return await db.query(tableName, where: 'date = ?', whereArgs: [date]);
  }



  Future<int> deleteRecord(int id) async {
    Database db = await database;
    return await db.delete(tableName, where: 'recordId = ?', whereArgs: [id]);
  }

  Future<int> updateRecord(String id, Map<String, dynamic> updatedValues) async {
    Database db = await database;
    return await db
        .update(tableName, updatedValues, where: 'recordId = ?', whereArgs: [id]);
  }

  Future<int> getTodayTotalStepSum() async {
    Database db = await database;
   // List<Map<String, dynamic>> records = await db.query(tableName);
    String date = CommonMethod.getDateFromDateTimeNow(DateTime.now());
     List<Map<String, dynamic>> records =  await db.query(tableName, where: 'date = ?', whereArgs: [date]);


    int totalSum=0;
    for (var record in records) {
      int totalStep = int.parse(record['steps'] ?? '0');
      totalSum += totalStep;
    }

    return totalSum;
  }



  Future<int> deleteAllRecords() async {
    Database db = await database;
    return await db.delete(tableName);
  }

  Future<void> insertAllRecordsOnLogin(var records) async {
    Database db = await database;
    for (var record in records) {
      await db.insert(tableName, record);
    }
  }

}

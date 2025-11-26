import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  Future<Database> getDatabase() async {
    final db = await openDatabase(
      'todolist.db',
      version: 1,
      onCreate: (db, version) => db.execute(
        'create table todoitems(id integer primary key autoincrement,txtValue text )',
      ),
      // onCreate: (db, version) {
      //   db.execute(
      //     'create table todoitems(id int primary key autoincrement,textV text )',
      //   );
      // },
    );
    return db;
  }

  Future<void> insertRecord(String textValue) async {
    final database = await getDatabase();
    database.execute('insert into todoitems(txtValue) values(?)', [textValue]);
    database.close();
  }

  Future<List<Map>> fetchData() async {
    final database = await getDatabase();
    List<Map> dbRecords = await database.rawQuery('select * from todoitems');
    for (int i = 0; i < dbRecords.length; i++) {
      print(dbRecords[i]);
    }
    database.close();
    return dbRecords;
  }

  Future<void> deleteData(int id) async {
    final database = await getDatabase();
    await database.delete('todoitems', where: 'id = ?', whereArgs: [id]);
    database.close();
  }

  Future<void> deleteAll() async {
    final database = await getDatabase();
    await database.delete('todoitems');
    database.close();
  }

  Future<void> updateRecord(int id, String txtValue) async {
    final database = await getDatabase();
    await database.update(
      'todoitems',
      {'txtValue': txtValue},
      where: 'id = ?',
      whereArgs: [id],
    );
    database.close();
  }
}

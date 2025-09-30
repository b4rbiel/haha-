import 'dart:io';

import 'package:manajemen_keuangan/models/transaksi_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';



//?Langkah 20-2: membuat database
class DatabaseInstance {
  final String databaseName = 'manajemen_keuangan';
  final int databaseVersion = 2;

  //? atribut di model transaksi
  final String namaTabel = 'transaksi';
  final String id = 'id';
  final String type = 'type';
  final String total = 'total';
  final String name = 'name';
  final String createAT = 'create_at';
  final String updateAT = 'update_at';

  Database? _database;
  Future<Database> database() async{
    if (_database != null) return _database!;
    _database = await _iniDatabase();
    return _database!;

  }

  Future<Database> _iniDatabase() async{
    Directory databaseDirectory = await getApplicationDocumentsDirectory();
    String path = join(databaseDirectory.path, databaseName);
    print ('database init');
    return openDatabase(path, version: databaseVersion, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async{
    await db.execute(
      'CREATE TABLE ${namaTabel} ($id INTEGER PRIMARY KEY, $name TEXT NULL, $type INTEGER, $total INTEGER, $createAT TEXT NULL)'
    );
  }

  Future<List<TransaksiModel>> getAll() async{
    final data = await _database!.query(namaTabel);
    List<TransaksiModel> result = 
    data.map((e) => TransaksiModel.fromJson(e)).toList();
    return result;
  }

  Future<int> insert(Map<String, dynamic> row) async{
    final query = await _database!.insert(namaTabel, row);
    return query;
  }
  
  Future<int> totalPemasukan() async {
    final query = await _database!.rawQuery(
      'SELECT SUM(total) as total FROM ${namaTabel} WHERE type = 1');
    return int.parse(query.first['total'].toString());
  }

  Future<int> totalPengeluaran() async {
    final query = await _database!.rawQuery(
      'SELECT SUM(total) as total FROM ${namaTabel} WHERE type = 2');
    return int.parse(query.first['total'].toString());
  }

  Future<int> hapus(idTransaksi) async {
    final db = await database();
    return await db.delete(
      namaTabel,
      where: 'id = ?',
      whereArgs: [idTransaksi],
      );
  }

  Future<int> update(int idTransaksi, Map<String, dynamic> row) async {
    final query = await _database!
    .update(namaTabel, row, where: '$id = ?', whereArgs: [idTransaksi]);
    return query;
  }
}


import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'package:trek_bikes_app/bike.dart';
import 'package:trek_bikes_app/category.dart';
import 'package:trek_bikes_app/db_helper.dart';

class BikeRepository {
  static Future<List<Bike>> getBikes() async {
    Database db = await DbHelper.instance.database;
    List<Map<String, Object?>> data = await db.query('bike');
    return data.map(Bike.fromMap).toList();
  }

  static Future<List<Bike>> getBikesByCategory(int id) async {
    Database db = await DbHelper.instance.database;
    String sql =
        "Select bike.* From bike Join subCategory On bike.subCategoryId = subCategory.id AND categoryId = ?";
    List<Map<String, Object?>> data = await db.rawQuery(sql, [id]);
    return data.map(Bike.fromMap).toList();
  }

  static Future<Bike?> getBike(int id) async {
    Database db = await DbHelper.instance.database;
    var data = await db.query('bike', where: 'id =?', whereArgs: [id]);
    if (data.isNotEmpty) {
      return Bike.fromMap(data.first);
    }
    return null;
  }

  static Future<List<Bike>> getBikesBySubCategories(List<int> ids) async {
    Database db = await DbHelper.instance.database;
    String sql =
        "Select * From bike where subCategoryId in (${ids.join(", ")})";
    List<Map<String, Object?>> data = await db.rawQuery(sql);
    return data.map(Bike.fromMap).toList();
  }

  static Future<List<Bike>> getBikesRelation(Bike bike) async {
    Database db = await DbHelper.instance.database;
    List<Map<String, Object?>> data = await db.query(
      'bike',
      where: 'subCategoryId = ? And id !=? ',
      whereArgs: [bike.subCategoryId, bike.id],
    );

    return data.map(Bike.fromMap).toList();
  }
}

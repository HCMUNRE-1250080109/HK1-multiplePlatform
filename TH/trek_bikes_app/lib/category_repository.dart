import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'package:trek_bikes_app/category.dart';
import 'package:trek_bikes_app/db_helper.dart';

class CategoryRepository {
  static Future<List<Category>> getCategories() async {
    Database db = await DbHelper.instance.database;
    List<Map<String, Object?>> data = await db.query('category ');
    return data.map(Category.fromMap).toList();
  }
}

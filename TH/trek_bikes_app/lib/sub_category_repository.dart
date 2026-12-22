import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'package:trek_bikes_app/category.dart';
import 'package:trek_bikes_app/db_helper.dart';
import 'package:trek_bikes_app/sub_category.dart';

class SubCategoryRepository {
  static Future<List<SubCategory>> getSubCategories() async {
    Database db = await DbHelper.instance.database;
    List<Map<String, Object?>> data = await db.query('subCategory');
    return data.map(SubCategory.fromMap).toList();
  }

  static Future<List<SubCategory>> getSubCategoriesByCategory(int id) async {
    Database db = await DbHelper.instance.database;
    List<Map<String, Object?>> data = await db.query(
      'subCategory',
      where: 'categoryId = ?',
      whereArgs: [id],
    );
    return data.map(SubCategory.fromMap).toList();
  }
}

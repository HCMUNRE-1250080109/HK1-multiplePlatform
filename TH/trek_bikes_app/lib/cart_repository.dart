import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'package:trek_bikes_app/cart.dart';
import 'package:trek_bikes_app/db_helper.dart';

class CartRepository {
  static Future<int> add(Cart obj) async {
    Database db = await DbHelper.instance.database;
    int updated = await db.rawUpdate(
      'UPDATE cart SET quantity = quantity + ? WHERE memberId = ? AND bikeId = ?',
      [obj.quantity, obj.memberId, obj.bikeId],
    );
    if (updated > 0) return updated;
    return await db.insert('cart', obj.toMap());
  }

  static Future<int> delete(int id) async {
    Database db = await DbHelper.instance.database;
    return await db.delete('cart', where: 'id=?', whereArgs: [id]);
  }

  static Future<int> updateQuantity(int id, int quantity) async {
    Database db = await DbHelper.instance.database;
    return await db.update(
      'cart',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<List<Cart>> getCarts(String id) async {
    Database db = await DbHelper.instance.database;
    String sql =
        "Select cart.*, name As bikeName, bike.price, bike.imageURL from cart JOIN bike on cart.bikeId = bike.id AND memberId = ?";
    var data = await db.rawQuery(sql, [id]);
    // List<Map<String, Object?>> data = await db.query(
    //   'cart',
    //   where: 'memberId =? ',
    //   whereArgs: [id],
    // );
    return data.map(Cart.fromMap).toList();
  }
}

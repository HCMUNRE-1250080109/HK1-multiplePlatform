import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'package:trek_bikes_app/db_helper.dart';
import 'package:trek_bikes_app/invoice.dart';
import 'package:trek_bikes_app/status.dart';

class InvoiceRepository {
  static Future<int> add(Invoice obj) async {
    Database db = await DbHelper.instance.database;
    int ret = await db.insert('invoice', obj.toMap());
    if (ret > 0) {
      String sql =
          """
        Insert into invoiceDetails(invoiceId, bikeId, price, quantity)
        Select ${obj.id}, cart.bikeId , bike.price, cart.quantity FROM cart JOIN bike On cart.bikeId = bike.id AND memberId =?;
      """;
      ret += await db.rawInsert(sql, [obj.memberId]);
      return ret;
    }

    return -1;
  }

  static Future<Invoice?> getInvoice(int id) async {
    Database db = await DbHelper.instance.database;
    String sql = 'Select * FROM Invoice WHERE id =?';
    List<Map<String, Object?>> data = await db.rawQuery(sql, [id]);
    if (data.isNotEmpty) return Invoice.fromMap(data.first);

    return null;
  }

  static Future<List<Map<String, Object?>>> getStatus(int id) async {
    Database db = await DbHelper.instance.database;
    return await db.query('invoices', where: 'id =?', whereArgs: [id]);
  }

  static Future<int> updateStatus(int id, int statusId) async {
    Database db = await DbHelper.instance.database;
    return await db.update(
      'invoice',
      {'statusId': statusId},
      where: 'id =?',
      whereArgs: [id],
    );
  }

  static Future<List<Status>> getStatuses() async {
    Database db = await DbHelper.instance.database;
    String sql = 'Select * FROM status ';
    List<Map<String, Object?>> data = await db.rawQuery(sql);

    return data.map((row) => Status.fromMap(row)).toList();
  }

  static Future<List<Invoice>> getInvoices() async {
    Database db = await DbHelper.instance.database;
    String sql = """SELECt Invoice.id, invoice.invoiceDate, invoice.statusId, status.name as statusName, Invoice.memberId, givenName, surname, SUM(price*quantity) As total FROM Invoice
      JOIN member ON invoice.memberID = member.id 
      Join invoiceDetails ON invoice.id = invoiceDetails.invoiceId
      Join status on invoice.statusId = status.id
      Group by Invoice.id , invoice.invoiceDate , invoice.statusId, invoice.memberId ,givenName, surname
    """;
    List<Map<String, Object?>> data = await db.rawQuery(sql);
    return data.map((row) => Invoice.fromMap(row)).toList();
  }

  static Future<List<Invoice>> getInvoicesByMember(String memberId) async {
    Database db = await DbHelper.instance.database;
    String sql = 'Select * FROM Invoice WHERE memberId =?';
    List<Map<String, Object?>> data = await db.rawQuery(sql, [memberId]);
    return data.map((row) => Invoice.fromMap(row)).toList();
  }
}

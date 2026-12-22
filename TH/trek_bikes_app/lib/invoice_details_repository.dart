import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'package:trek_bikes_app/db_helper.dart';
import 'package:trek_bikes_app/invoice_details.dart';

class InvoiceDetailsRepository {
  static Future<List<InvoiceDetails>> getInvoiceDetails(int id) async {
    Database db = await DbHelper.instance.database;
    String sql = """Select invoiceDetails.* , bike.name as bikeName, imageUrl from invoiceDetails
      Join bike on invoiceDetails.bikeId = bike.id WHERE invoiceId = ?""";
    List<Map<String, Object?>> data = await db.rawQuery(sql, [id]);
    return data.map((row) => InvoiceDetails.fromMap(row)).toList();
  }
}

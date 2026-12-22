import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'package:trek_bikes_app/db_helper.dart';
import 'package:trek_bikes_app/status.dart';

class StatusRepository {
  static Future<List<Status>> getStatuses() async {
    Database db = await DbHelper.instance.database;
    List<Map<String, Object?>> data = await db.query('status');
    return data.map(Status.fromMap).toList();
  }
}

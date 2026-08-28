import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';
import '../models/trip.dart';

class TripDatabase {
  Database? _database;

  Future<Database> get database async {
    _database ??= await openDatabase(
      path.join(await getDatabasesPath(), 'rehlaty.db'),
      version: 1,
      onCreate: (db, _) => db.execute(
        'CREATE TABLE trips(id INTEGER PRIMARY KEY AUTOINCREMENT, data TEXT NOT NULL)',
      ),
    );
    return _database!;
  }

  Future<void> save(Trip trip) async =>
      (await database).insert('trips', {'data': trip.toJson()});

  Future<void> update(Trip oldTrip, Trip newTrip) async =>
      (await database).update(
        'trips',
        {'data': newTrip.toJson()},
        where: 'data = ?',
        whereArgs: [oldTrip.toJson()],
      );

  Future<void> delete(Trip trip) async => (await database).delete(
    'trips',
    where: 'data = ?',
    whereArgs: [trip.toJson()],
  );

  Future<List<Trip>> all() async {
    final rows = await (await database).query('trips', orderBy: 'id DESC');
    return rows.map((row) => Trip.fromJson(row['data'] as String)).toList();
  }

  Future<void> clear() async => (await database).delete('trips');
}

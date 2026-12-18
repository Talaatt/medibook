import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../contract/services.dart';
import '../models/appointment.dart';
import '../variant.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  // Tests pass their own factory and path; the app uses the defaults.
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
      : _factory = factory,
        _path = path;

  final DatabaseFactory? _factory;
  final String? _path;
  Future<Database>? _db;

  // Opens the database once, the first time it is needed.
  Future<Database> get _database => _db ??= _open();

  Future<Database> _open() async {
    final factory = _factory ?? databaseFactory;
    final path = _path ?? p.join(await factory.getDatabasesPath(), 'medibook.db');
    return factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) => db.execute('''
          CREATE TABLE appointments (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            doctorId INTEGER NOT NULL,
            doctorName TEXT NOT NULL,
            patientName TEXT NOT NULL,
            phone TEXT NOT NULL,
            date TEXT NOT NULL,
            time TEXT NOT NULL,
            userEmail TEXT NOT NULL
          )
        '''),
      ),
    );
  }

  @override
  Future<int> insert(Appointment appointment) async {
    final db = await _database;
    final row = appointment.toMap()..remove('id'); // SQLite picks the id
    return db.insert('appointments', row);
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await _database;
    final rows = await db.query(
      'appointments',
      orderBy: sortNewestFirst ? 'date DESC, time DESC' : 'date ASC, time ASC',
    );
    return rows.map((row) => Appointment.fromMap(row)).toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await _database;
    await db.delete('appointments', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() async {
    if (_db == null) return;
    final db = await _db!;
    await db.close();
    _db = null;
  }
}
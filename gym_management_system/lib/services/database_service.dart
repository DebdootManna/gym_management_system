
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:io';

import '../models/member.dart';
import '../models/fee.dart';

class DatabaseService {
  static const String _databaseName = 'gym_management.db';
  static const int _databaseVersion = 1;

  static const String _membersTable = 'members';
  static const String _feesTable = 'fees';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  

  Future<Database> _initDatabase() async {
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      final databaseFactory = databaseFactoryFfi;
      final String path = join(await getDatabasesPath(), _databaseName);
      final db = await databaseFactory.openDatabase(
        path,
        options: OpenDatabaseOptions(
          version: _databaseVersion,
          onCreate: _onCreate,
        ),
      );
      await _insertSampleData(db);
      return db;
    } else {
      final String path = join(await getDatabasesPath(), _databaseName);
      final db = await openDatabase(
        path,
        version: _databaseVersion,
        onCreate: _onCreate,
      );
      await _insertSampleData(db);
      return db;
    }
  }

  Future<void> _insertSampleData(Database db) async {
    final count = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM $_membersTable'));
    if (count == 0) {
      await db.execute('''
        INSERT INTO $_membersTable (name, contact, membershipPlan, attendance) VALUES
          ("John Doe", "1234567890", "Gold", "Present"),
          ("Jane Doe", "0987654321", "Silver", "Absent"),
          ("Peter Jones", "1112223333", "Bronze", "Present"),
          ("Mary Smith", "4445556666", "Gold", "Absent")
      ''');

      await db.execute('''
        INSERT INTO $_feesTable (memberId, paymentStatus, dueDate, paymentHistory) VALUES
          (1, "Paid", "2025-10-01", "Paid on 2025-09-28"),
          (2, "Due", "2025-10-05", "-"),
          (3, "Paid", "2025-10-01", "Paid on 2025-09-29"),
          (4, "Due", "2025-10-05", "-")
      ''');
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_membersTable(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        contact TEXT NOT NULL,
        membershipPlan TEXT NOT NULL,
        attendance TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $_feesTable(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        memberId INTEGER NOT NULL,
        paymentStatus TEXT NOT NULL,
        dueDate TEXT NOT NULL,
        paymentHistory TEXT NOT NULL,
        FOREIGN KEY (memberId) REFERENCES $_membersTable(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      INSERT INTO $_membersTable (name, contact, membershipPlan, attendance) VALUES
        ("John Doe", "1234567890", "Gold", "Present"),
        ("Jane Doe", "0987654321", "Silver", "Absent")
    ''');

    await db.execute('''
      INSERT INTO $_feesTable (memberId, paymentStatus, dueDate, paymentHistory) VALUES
        (1, "Paid", "2025-10-01", "Paid on 2025-09-28"),
        (2, "Due", "2025-10-05", "-")
    ''');
  }

  Future<int> insertMember(Member member) async {
    final db = await database;
    final memberId = await db.insert(_membersTable, member.toMap());
    final defaultFee = Fee(
      memberId: memberId,
      paymentStatus: 'Due',
      dueDate: DateTime.now().add(const Duration(days: 30)).toIso8601String().substring(0, 10),
      paymentHistory: '-',
    );
    await insertFee(defaultFee);
    return memberId;
  }

  Future<List<Member>> getMembers() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(_membersTable);
    return List.generate(maps.length, (i) {
      return Member(
        id: maps[i]['id'],
        name: maps[i]['name'],
        contact: maps[i]['contact'],
        membershipPlan: maps[i]['membershipPlan'],
        attendance: maps[i]['attendance'],
      );
    });
  }

  Future<int> updateMember(Member member) async {
    final db = await database;
    return await db.update(
      _membersTable,
      member.toMap(),
      where: 'id = ?',
      whereArgs: [member.id],
    );
  }

  Future<int> deleteMember(int id) async {
    final db = await database;
    await db.delete(
      _feesTable,
      where: 'memberId = ?',
      whereArgs: [id],
    );
    return await db.delete(
      _membersTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> insertFee(Fee fee) async {
    final db = await database;
    return await db.insert(_feesTable, fee.toMap());
  }

  Future<List<Fee>> getFees(int memberId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _feesTable,
      where: 'memberId = ?',
      whereArgs: [memberId],
    );
    return List.generate(maps.length, (i) {
      return Fee(
        id: maps[i]['id'],
        memberId: maps[i]['memberId'],
        paymentStatus: maps[i]['paymentStatus'],
        dueDate: maps[i]['dueDate'],
        paymentHistory: maps[i]['paymentHistory'],
      );
    });
  }

  Future<int> updateFee(Fee fee) async {
    final db = await database;
    return await db.update(
      _feesTable,
      fee.toMap(),
      where: 'id = ?',
      whereArgs: [fee.id],
    );
  }

  Future<int> deleteFee(int id) async {
    final db = await database;
    return await db.delete(
      _feesTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}


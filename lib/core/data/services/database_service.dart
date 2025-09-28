import 'dart:async';
import 'package:locket_clone/test/seed_db.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SQLiteService {
  SQLiteService._();
  static final SQLiteService I = SQLiteService._();
  factory SQLiteService() => I;

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, v) async {
        await _onCreate(db, v);
        await seedDatabase(db);
      },
      onUpgrade: _onUpgrade,
    );
  }

  FutureOr<void> _onCreate(Database db, int version) async {
    // Users
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        username TEXT UNIQUE NOT NULL,
        first_name TEXT NOT NULL,
        last_name TEXT NOT NULL,
        avatar_url TEXT
      );
    ''');

    // Friends
    await db.execute('''
      CREATE TABLE friends (
        a_user_id TEXT NOT NULL,
        b_user_id TEXT NOT NULL,
        status INTEGER NOT NULL,
        created_at INTEGER NOT NULL,
        updated_at INTEGER,
        PRIMARY KEY (a_user_id, b_user_id),
        FOREIGN KEY (a_user_id) REFERENCES users(id),
        FOREIGN KEY (b_user_id) REFERENCES users(id)
      );
    ''');

    // CloseUps
    await db.execute('''
      CREATE TABLE closeups (
        id TEXT PRIMARY KEY,
        poster TEXT NOT NULL,
        image_url TEXT NOT NULL,
        content TEXT,
        created_at INTEGER NOT NULL,
        FOREIGN KEY (poster) REFERENCES users(id)
      );
    ''');

    // Shares
    await db.execute('''
      CREATE TABLE shares (
        id TEXT PRIMARY KEY,
        closeup_id TEXT NOT NULL,
        receiver_id TEXT NOT NULL,
        emoji TEXT,
        created_at INTEGER NOT NULL,
        FOREIGN KEY (closeup_id) REFERENCES closeups(id),
        FOREIGN KEY (receiver_id) REFERENCES users(id)
      );
    ''');

    // Conversations
    await db.execute('''
      CREATE TABLE conversations (
        id TEXT PRIMARY KEY,
        a_user_id TEXT NOT NULL,
        b_user_id TEXT NOT NULL,
        a_last_read INTEGER,
        b_last_read INTEGER,
        FOREIGN KEY (a_user_id) REFERENCES users(id),
        FOREIGN KEY (b_user_id) REFERENCES users(id)
      );
    ''');

    // Messages
    await db.execute('''
      CREATE TABLE messages (
        id TEXT PRIMARY KEY,
        conversation_id TEXT NOT NULL,
        sender_id TEXT NOT NULL,
        content TEXT NOT NULL,
        emoji TEXT,
        closeup_reply_id TEXT,
        status INTEGER NOT NULL,
        created_at INTEGER NOT NULL,
        FOREIGN KEY (conversation_id) REFERENCES conversations(id),
        FOREIGN KEY (sender_id) REFERENCES users(id),
        FOREIGN KEY (closeup_reply_id) REFERENCES shares(id)
      );
    ''');

    // Indexes for performance
    await db.execute(
      'CREATE INDEX idx_msg_conv_time ON messages(conversation_id, created_at DESC);',
    );
    await db.execute('CREATE INDEX idx_friends_auser ON friends(a_user_id);');
    await db.execute('CREATE INDEX idx_friends_buser ON friends(b_user_id);');
  }

  FutureOr<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // handle schema migration here if needed
  }

  /// Xóa toàn bộ DB (cho logout/reset)
  Future<void> clearAll() async {
    final db = await database;
    await db.delete('messages');
    await db.delete('conversations');
    await db.delete('shares');
    await db.delete('closeups');
    await db.delete('friends');
    await db.delete('users');
  }

  /// Đóng DB (nếu cần)
  Future<void> close() async {
    final db = await database;
    await db.close();
    _db = null;
  }
}

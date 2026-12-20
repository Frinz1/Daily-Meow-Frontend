import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Represents an offline mutation queued safely with a client-generated
/// Idempotency-Key so retries never duplicate XP or Gold.
///
/// SECURITY: Never store JWTs, emails, or passwords in this SQLite queue.
class OfflineQueueItem {
  const OfflineQueueItem({
    required this.idempotencyKey,
    required this.action,
    required this.payloadJson,
    required this.createdAtIso,
  });

  final String idempotencyKey;
  final String action; // e.g. 'complete_quest' | 'undo_quest_completion'
  final String payloadJson;
  final String createdAtIso;
}

abstract class OfflineQueueStore {
  Future<void> enqueue(OfflineQueueItem item);
  Future<List<OfflineQueueItem>> pending();
  Future<void> remove(String idempotencyKey);
  Future<void> clearAll();
}

/// Real persistent SQLite offline queue for mobile runtime.
class SqfliteOfflineQueueStore implements OfflineQueueStore {
  Database? _db;

  Future<Database> _open() async {
    if (_db != null) return _db!;
    final dbPath = p.join(await getDatabasesPath(), 'daily_meow_queue.db');
    _db = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE offline_queue (
            idempotency_key TEXT PRIMARY KEY,
            action          TEXT NOT NULL,
            payload_json    TEXT NOT NULL,
            created_at_iso  TEXT NOT NULL
          )
        ''');
      },
    );
    return _db!;
  }

  @override
  Future<void> enqueue(OfflineQueueItem item) async {
    final db = await _open();
    await db.insert(
      'offline_queue',
      {
        'idempotency_key': item.idempotencyKey,
        'action': item.action,
        'payload_json': item.payloadJson,
        'created_at_iso': item.createdAtIso,
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  @override
  Future<List<OfflineQueueItem>> pending() async {
    final db = await _open();
    final rows = await db.query('offline_queue', orderBy: 'created_at_iso ASC');
    return rows
        .map(
          (r) => OfflineQueueItem(
            idempotencyKey: r['idempotency_key'] as String,
            action: r['action'] as String,
            payloadJson: r['payload_json'] as String,
            createdAtIso: r['created_at_iso'] as String,
          ),
        )
        .toList();
  }

  @override
  Future<void> remove(String idempotencyKey) async {
    final db = await _open();
    await db.delete(
      'offline_queue',
      where: 'idempotency_key = ?',
      whereArgs: [idempotencyKey],
    );
  }

  @override
  Future<void> clearAll() async {
    final db = await _open();
    await db.delete('offline_queue');
  }
}

/// Lightweight in-memory queue for widget/unit tests.
class InMemoryOfflineQueueStore implements OfflineQueueStore {
  final Map<String, OfflineQueueItem> _items = {};

  @override
  Future<void> enqueue(OfflineQueueItem item) async {
    _items.putIfAbsent(item.idempotencyKey, () => item);
  }

  @override
  Future<List<OfflineQueueItem>> pending() async => _items.values.toList();

  @override
  Future<void> remove(String idempotencyKey) async {
    _items.remove(idempotencyKey);
  }

  @override
  Future<void> clearAll() async => _items.clear();
}

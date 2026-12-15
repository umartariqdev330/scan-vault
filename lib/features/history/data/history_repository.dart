import '../../../core/database/database_helper.dart';
import '../../../shared/models/scan_record.dart';

class HistoryRepository {
  final DatabaseHelper _db;

  HistoryRepository(this._db);

  Future<List<ScanRecord>> getAll() => _db.getAll();

  Future<List<ScanRecord>> search(String query) => _db.search(query);

  Future<ScanRecord> add(ScanRecord record) async {
    final id = await _db.insert(record);
    return record.copyWith(id: id);
  }

  Future<void> delete(int id) => _db.delete(id);

  Future<void> clearAll() => _db.deleteAll();
}

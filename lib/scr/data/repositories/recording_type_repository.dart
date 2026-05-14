import 'package:sqlite3/sqlite3.dart';
import 'package:studiomusic/scr/domain/models/recording_type.dart';

class RecordingTypeRepository {
  final Database db;

  RecordingTypeRepository(this.db);

  void create(RecordingType item) {
    db.execute(
      '''
      INSERT INTO recording_types (id, name)
      VALUES (?, ?)
      ''',
      [item.id, item.name],
    );
  }

  List<RecordingType> getAll() {
    final result = db.select('SELECT * FROM recording_types');
    return result.map((row) => RecordingType.fromMap(row)).toList();
  }

  RecordingType? getById(String id) {
    final result = db.select(
      'SELECT * FROM recording_types WHERE id = ?',
      [id],
    );

    if (result.isEmpty) return null;
    return RecordingType.fromMap(result.first);
  }

  void update(RecordingType item) {
    db.execute(
      '''
      UPDATE recording_types
      SET name = ?
      WHERE id = ?
      ''',
      [item.name, item.id],
    );
  }

  void delete(String id) {
    db.execute(
      'DELETE FROM recording_types WHERE id = ?',
      [id],
    );
  }
}
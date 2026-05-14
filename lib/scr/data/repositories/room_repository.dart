import 'package:sqlite3/sqlite3.dart';
import 'package:studiomusic/scr/domain/models/room.dart';

class RoomRepository {
  final Database db;

  RoomRepository(this.db);

  void create(Room room) {
    db.execute(
      'INSERT INTO rooms (id, name) VALUES (?, ?)',
      [room.id, room.name],
    );
  }

  List<Room> getAll() {
    final result = db.select('SELECT * FROM rooms');
    return result.map((r) => Room.fromMap(r)).toList();
  }

  Room? getById(String id) {
    final result = db.select(
      'SELECT * FROM rooms WHERE id = ?',
      [id],
    );

    if (result.isEmpty) return null;
    return Room.fromMap(result.first);
  }

  void update(Room room) {
    db.execute(
      '''
      UPDATE rooms
      SET name = ?
      WHERE id = ?
      ''',
      [room.name, room.id],
    );
  }

  void delete(String id) {
    db.execute(
      'DELETE FROM rooms WHERE id = ?',
      [id],
    );
  }
}
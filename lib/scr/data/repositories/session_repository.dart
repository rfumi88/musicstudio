import 'package:sqlite3/sqlite3.dart';
import 'package:studiomusic/scr/domain/models/session.dart';

class SessionRepository {
  final Database db;

  SessionRepository(this.db);

  void create(MusicSession s) {
    db.execute(
      '''
      INSERT INTO sessions (
        id,
        clientId,
        sessionDate,
        startTime,
        endTime,
        recordingTypeId,
        roomId,
        hasDiscountCard,
        price
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
      ''',
      [
        s.id,
        s.clientId,
        s.sessionDate.toIso8601String(),
        s.startTime,
        s.endTime,
        s.recordingTypeId,
        s.roomId,
        s.hasDiscountCard ? 1 : 0,
        s.price,
      ],
    );
  }

  List<MusicSession> getAll() {
    final result = db.select('SELECT * FROM sessions');
    return result.map((r) => MusicSession.fromMap(r)).toList();
  }

  MusicSession? getById(String id) {
    final result = db.select(
      'SELECT * FROM sessions WHERE id = ?',
      [id],
    );

    if (result.isEmpty) return null;
    return MusicSession.fromMap(result.first);
  }

  List<MusicSession> getByClient(String clientId) {
    final result = db.select(
      'SELECT * FROM sessions WHERE clientId = ?',
      [clientId],
    );

    return result.map((r) => MusicSession.fromMap(r)).toList();
  }

  void update(MusicSession s) {
    db.execute(
      '''
      UPDATE sessions SET
        clientId = ?,
        sessionDate = ?,
        startTime = ?,
        endTime = ?,
        recordingTypeId = ?,
        roomId = ?,
        hasDiscountCard = ?,
        price = ?
      WHERE id = ?
      ''',
      [
        s.clientId,
        s.sessionDate.toIso8601String(),
        s.startTime,
        s.endTime,
        s.recordingTypeId,
        s.roomId,
        s.hasDiscountCard ? 1 : 0,
        s.price,
        s.id,
      ],
    );
  }

  void delete(String id) {
    db.execute(
      'DELETE FROM sessions WHERE id = ?',
      [id],
    );
  }
}
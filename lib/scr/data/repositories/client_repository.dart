import 'package:sqlite3/sqlite3.dart';
import 'package:studiomusic/scr/domain/models/client.dart';

class ClientRepository {
  final Database db;

  ClientRepository(this.db);

  void create(Client client) {
    db.execute(
      '''
      INSERT INTO clients (
        id, firstName, lastName, middleName,
        phone, email, nickname, cardNumber
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
      ''',
      [
        client.id,
        client.firstName,
        client.lastName,
        client.middleName,
        client.phone,
        client.email,
        client.nickname,
        client.cardNumber,
      ],
    );
  }

  List<Client> getAll() {
    final result = db.select('SELECT * FROM clients');

    return result.map((row) => Client.fromMap(row)).toList();
  }

  Client? getById(String id) {
    final result = db.select(
      'SELECT * FROM clients WHERE id = ?',
      [id],
    );

    if (result.isEmpty) return null;
    return Client.fromMap(result.first);
  }

  void update(Client client) {
    db.execute(
      '''
      UPDATE clients SET
        firstName = ?,
        lastName = ?,
        middleName = ?,
        phone = ?,
        email = ?,
        nickname = ?,
        cardNumber = ?
      WHERE id = ?
      ''',
      [
        client.firstName,
        client.lastName,
        client.middleName,
        client.phone,
        client.email,
        client.nickname,
        client.cardNumber,
        client.id,
      ],
    );
  }

  void delete(String id) {
    db.execute(
      'DELETE FROM clients WHERE id = ?',
      [id],
    );
  }
}
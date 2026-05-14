import 'package:test/test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:studiomusic/studiomusic.dart';

void main() {
  late Database db;
  late ClientRepository repo;

  setUp(() {
    db = sqlite3.openInMemory();
    repo = ClientRepository(db);

    db.execute('''
      CREATE TABLE clients (
        id TEXT PRIMARY KEY,
        firstName TEXT,
        lastName TEXT,
        middleName TEXT,
        phone TEXT,
        email TEXT,
        nickname TEXT,
        cardNumber TEXT
      );
    ''');
  });

  tearDown(() {
    db.dispose();
  });

  test('insert and read client', () {
    final client = Client(
      id: '1',
      firstName: 'Ivan',
      lastName: 'Petrov',
      middleName: null,
      phone: '123',
      email: 'mail@test.com',
      nickname: 'ivan',
      cardNumber: '111',
    );

    repo.create(client);

    final result = repo.getAll();

    expect(result.length, 1);
    expect(result.first.firstName, 'Ivan');
  });

  test('delete client', () {
    final client = Client(
      id: '1',
      firstName: 'Ivan',
      lastName: 'Petrov',
      middleName: null,
      phone: '123',
      email: 'mail@test.com',
      nickname: 'ivan',
      cardNumber: '111',
    );

    repo.create(client);
    repo.delete('1');

    final result = repo.getAll();

    expect(result.isEmpty, true);
  });
}
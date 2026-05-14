import 'package:studiomusic/studiomusic.dart';
import 'package:test/test.dart';

void main() {
  group('Domain models test', () {
    test('Client toMap/fromMap', () {
      final client = Client(
        id: '1',
        firstName: 'Ivan',
        lastName: 'Petrov',
        middleName: null,
        phone: '123',
        email: 'test@mail.com',
        nickname: 'ivan',
        cardNumber: '1111',
      );

      final map = client.toMap();
      final result = Client.fromMap(map);

      expect(result.id, client.id);
      expect(result.firstName, client.firstName);
      expect(result.lastName, client.lastName);
      expect(result.phone, client.phone);
    });

    test('Room toMap/fromMap', () {
      final room = Room(id: '1', name: 'Studio A');

      final map = room.toMap();
      final result = Room.fromMap(map);

      expect(result.id, room.id);
      expect(result.name, room.name);
    });

    test('RecordingType toMap/fromMap', () {
      final type = RecordingType(id: '1', name: 'Vocal');

      final map = type.toMap();
      final result = RecordingType.fromMap(map);

      expect(result.id, type.id);
      expect(result.name, type.name);
    });

    test('Session toMap/fromMap', () {
      final session = MusicSession(
        id: '1',
        clientId: '10',
        roomId: '2',
        recordingTypeId: '3',
        sessionDate: DateTime.parse('2026-01-01'),
        startTime: '10:00',
        endTime: '11:00',
        hasDiscountCard: true,
        price: 100.0,
      );

      final map = session.toMap();
      final result = MusicSession.fromMap(map);

      expect(result.id, session.id);
      expect(result.clientId, session.clientId);
      expect(result.price, session.price);
      expect(result.hasDiscountCard, session.hasDiscountCard);
    });
  });
}
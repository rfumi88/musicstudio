import 'dart:io';

import 'package:studiomusic/scr/domain/validators/datetime_validator.dart';
import 'package:studiomusic/scr/domain/validators/number_validator.dart';
import 'package:studiomusic/scr/domain/validators/text_validator.dart';

import 'package:studiomusic/scr/cli/input_helper.dart';
import 'package:studiomusic/scr/data/repositories/client_repository.dart';
import 'package:studiomusic/scr/data/repositories/recording_type_repository.dart';
import 'package:studiomusic/scr/data/repositories/room_repository.dart';
import 'package:studiomusic/scr/data/repositories/session_repository.dart';
import 'package:studiomusic/scr/data/repositories/style_repository.dart';

import 'package:studiomusic/scr/domain/models/client.dart';
import 'package:studiomusic/scr/domain/models/recording_type.dart';
import 'package:studiomusic/scr/domain/models/room.dart';
import 'package:studiomusic/scr/domain/models/session.dart';
import 'package:studiomusic/scr/domain/models/style.dart';

void runMenu({
  required ClientRepository clientRepo,
  required SessionRepository sessionRepo,
  required RoomRepository roomRepo,
  required RecordingTypeRepository typeRepo,
  required StyleRepository styleRepo,
}) {
  while (true) {
    stdout.writeln('''
Музыкальная студия
1  - список клиентов
2  - добавить клиента
3  - удалить клиента

4  - список комнат
5  - добавить комнату
6  - удалить комнату

7  - список типов записи
8  - добавить тип записи
9  - удалить тип записи

10 - список сессий
11 - добавить сессию
12 - удалить сессию

13 - список стилей
14 - добавить стиль
15 - удалить стиль

0  - выход

Выберите пункт: ''');

    final choice = stdin.readLineSync()?.trim() ?? '';

    switch (choice) {
      case '1':
        _printClients(clientRepo);
        break;
      case '2':
        _addClient(clientRepo);
        break;
      case '3':
        _deleteClient(clientRepo);
        break;

      case '4':
        _printRooms(roomRepo);
        break;
      case '5':
        _addRoom(roomRepo);
        break;
      case '6':
        _deleteRoom(roomRepo);
        break;

      case '7':
        _printTypes(typeRepo);
        break;
      case '8':
        _addType(typeRepo);
        break;
      case '9':
        _deleteType(typeRepo);
        break;

      case '10':
        _printSessions(sessionRepo);
        break;
      case '11':
        _addSession(sessionRepo);
        break;
      case '12':
        _deleteSession(sessionRepo);
        break;

      case '13':
        _printStyles(styleRepo);
        break;
      case '14':
        _addStyle(styleRepo);
        break;
      case '15':
        _deleteStyle(styleRepo);
        break;

      case '0':
        stdout.writeln('Выход...');
        return;

      default:
        stdout.writeln('Неизвестная команда');
    }

    stdout.writeln();
  }
}

/* ---------------- CLIENT ---------------- */

void _printClients(ClientRepository repo) {
  final list = repo.getAll();

  if (list.isEmpty) {
    stdout.writeln('Клиентов нет');
    return;
  }

  for (final c in list) {
    stdout.writeln('id: ${c.id} | ${c.firstName} ${c.lastName} | ${c.phone}');
  }
}

void _addClient(ClientRepository repo) {
  final id = readInput('id: ');

  String firstName;
  do {
    firstName = readInput('имя: ');
  } while (!isNotEmptyText(firstName));

  String lastName;
  do {
    lastName = readInput('фамилия: ');
  } while (!isNotEmptyText(lastName));

  final middleName = readInput('отчество (можно пусто): ');

  String phone;
  do {
    phone = readInput('телефон: ');
  } while (!isNotEmptyText(phone));

  String email;
  do {
    email = readInput('email: ');
  } while (!isNotEmptyText(email));

  String nickname;
  do {
    nickname = readInput('ник: ');
  } while (!isNotEmptyText(nickname));

  String cardNumber;
  do {
    cardNumber = readInput('карта: ');
  } while (!isNotEmptyText(cardNumber));

  repo.create(Client(
    id: id,
    firstName: firstName,
    lastName: lastName,
    middleName: middleName.isEmpty ? null : middleName,
    phone: phone,
    email: email,
    nickname: nickname,
    cardNumber: cardNumber,
  ));

  stdout.writeln('Клиент добавлен');
}

void _deleteClient(ClientRepository repo) {
  final id = readInput('id клиента: ');
  repo.delete(id);
  stdout.writeln('Удалено (если существовал)');
}

/* ---------------- ROOMS ---------------- */

void _printRooms(RoomRepository repo) {
  final list = repo.getAll();

  if (list.isEmpty) {
    stdout.writeln('Комнат нет');
    return;
  }

  for (final r in list) {
    stdout.writeln('id: ${r.id} | ${r.name}');
  }
}

void _addRoom(RoomRepository repo) {
  final id = readInput('id: ');

  String name;
  do {
    name = readInput('название: ');
  } while (!isNotEmptyText(name));

  repo.create(Room(id: id, name: name));
  stdout.writeln('Комната добавлена');
}

void _deleteRoom(RoomRepository repo) {
  final id = readInput('id: ');
  repo.delete(id);
}

/* ---------------- TYPES ---------------- */

void _printTypes(RecordingTypeRepository repo) {
  final list = repo.getAll();

  if (list.isEmpty) {
    stdout.writeln('Типов нет');
    return;
  }

  for (final t in list) {
    stdout.writeln('id: ${t.id} | ${t.name}');
  }
}

void _addType(RecordingTypeRepository repo) {
  final id = readInput('id: ');

  String name;
  do {
    name = readInput('название: ');
  } while (!isNotEmptyText(name));

  repo.create(RecordingType(id: id, name: name));
}

void _deleteType(RecordingTypeRepository repo) {
  final id = readInput('id: ');
  repo.delete(id);
}

/* ---------------- SESSIONS ---------------- */

void _printSessions(SessionRepository repo) {
  final list = repo.getAll();

  if (list.isEmpty) {
    stdout.writeln('Сессий нет');
    return;
  }

  for (final s in list) {
    stdout.writeln(
      'id: ${s.id} | client: ${s.clientId} | room: ${s.roomId} | type: ${s.recordingTypeId} | ${s.sessionDate} | ${s.startTime}-${s.endTime} | ${s.price}',
    );
  }
}

void _addSession(SessionRepository repo) {
  final id = readInput('id: ');
  final clientId = readInput('clientId: ');
  final roomId = readInput('roomId: ');
  final typeId = readInput('recordingTypeId: ');

  String date;
  do {
    date = readInput('date (YYYY-MM-DD): ');
  } while (!isValidDate(date));

  String start;
  do {
    start = readInput('start time: ');
  } while (!isValidTime(start));

  String end;
  do {
    end = readInput('end time: ');
  } while (!isValidTime(end));

  String priceStr;
  do {
    priceStr = readInput('price: ');
  } while (!isPositiveNumber(priceStr));

  final price = double.parse(priceStr);
  final hasCard = readInput('discount card (y/n): ') == 'y';

  repo.create(MusicSession(
    id: id,
    clientId: clientId,
    roomId: roomId,
    recordingTypeId: typeId,
    sessionDate: DateTime.parse(date),
    startTime: start,
    endTime: end,
    hasDiscountCard: hasCard,
    price: price,
  ));

  stdout.writeln('Сессия добавлена');
}

void _deleteSession(SessionRepository repo) {
  final id = readInput('id: ');
  repo.delete(id);
}

/* ---------------- STYLE ---------------- */

void _printStyles(StyleRepository repo) {
  final list = repo.getAll();

  if (list.isEmpty) {
    stdout.writeln('Стилей нет');
    return;
  }

  for (final s in list) {
    stdout.writeln('id: ${s.id} | ${s.name}');
  }
}

void _addStyle(StyleRepository repo) {
  final name = readInput('название: ');

  if (!isNotEmptyText(name)) {
    stdout.writeln('Пустое имя');
    return;
  }

  repo.create(Style(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    name: name,
  ));

  stdout.writeln('Стиль добавлен');
}

void _deleteStyle(StyleRepository repo) {
  final id = readInput('id: ');
  repo.delete(id);
}
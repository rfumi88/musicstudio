import 'package:sqlite3/sqlite3.dart';

import 'package:studiomusic/scr/cli/menu.dart';

import 'package:studiomusic/scr/data/repositories/client_repository.dart';
import 'package:studiomusic/scr/data/repositories/session_repository.dart';
import 'package:studiomusic/scr/data/repositories/room_repository.dart';
import 'package:studiomusic/scr/data/repositories/recording_type_repository.dart';
import 'package:studiomusic/scr/data/repositories/style_repository.dart';
import 'package:studiomusic/scr/data/database.dart';

void main() {
  final dbWrapper = MusicStudioDatabase.inApp();
  final db = dbWrapper.sqlite; 

  final clientRepo = ClientRepository(db);
  final sessionRepo = SessionRepository(db);
  final roomRepo = RoomRepository(db);
  final typeRepo = RecordingTypeRepository(db);
  final styleRepo = StyleRepository(db);

  runMenu(
    clientRepo: clientRepo,
    sessionRepo: sessionRepo,
    roomRepo: roomRepo,
    typeRepo: typeRepo,
    styleRepo: styleRepo
  );

  db.dispose();
}

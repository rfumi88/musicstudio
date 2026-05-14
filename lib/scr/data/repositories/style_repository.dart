import 'package:sqlite3/sqlite3.dart';
import 'package:studiomusic/scr/domain/models/style.dart';

class StyleRepository {
  final Database db;

  StyleRepository(this.db);


  void create(Style style) {
    db.execute(
      '''
      INSERT INTO styles (id, name)
      VALUES (?, ?)
      ''',
      [style.id, style.name],
    );
  }

  
  List<Style> getAll() {
    final result = db.select('SELECT * FROM styles');

    return result.map((row) => Style.fromMap(row)).toList();
  }


  Style? getById(String id) {
    final result = db.select(
      'SELECT * FROM styles WHERE id = ?',
      [id],
    );

    if (result.isEmpty) return null;
    return Style.fromMap(result.first);
  }

 
  void update(Style style) {
    db.execute(
      '''
      UPDATE styles
      SET name = ?
      WHERE id = ?
      ''',
      [style.name, style.id],
    );
  }


  void delete(String id) {
    db.execute(
      'DELETE FROM styles WHERE id = ?',
      [id],
    );
  }
}
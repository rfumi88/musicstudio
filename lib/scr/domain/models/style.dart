import 'identity.dart';

class Style implements Identity {
  @override
  final String id;

  final String name;

  const Style({
    required this.id,
    required this.name,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
      };

  factory Style.fromMap(Map<String, dynamic> map) {
    return Style(
      id: map['id'].toString(),
      name: map['name'] as String,
    );
  }
}
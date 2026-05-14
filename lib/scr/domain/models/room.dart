import 'identity.dart';

class Room implements Identity {
  @override
  final String id;

  final String name;

  const Room({
    required this.id,
    required this.name,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
      };

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      id: map['id'].toString(),
      name: map['name'] as String,
    );
  }
}
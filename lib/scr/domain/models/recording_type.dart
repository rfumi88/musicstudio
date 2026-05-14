import 'identity.dart';

class RecordingType implements Identity {
  @override
  final String id;

  final String name;

  const RecordingType({
    required this.id,
    required this.name,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
      };

  factory RecordingType.fromMap(Map<String, dynamic> map) {
    return RecordingType(
      id: map['id'].toString(),
      name: map['name'] as String,
    );
  }
}
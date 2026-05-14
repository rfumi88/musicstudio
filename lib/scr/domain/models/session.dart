import 'identity.dart';

class MusicSession implements Identity {
  @override
  final String id;

  final String clientId;
  final DateTime sessionDate;

  final String startTime;
  final String endTime;

  final String recordingTypeId;
  final String roomId;

  final bool hasDiscountCard;
  final double price;

  const MusicSession({
    required this.id,
    required this.clientId,
    required this.sessionDate,
    required this.startTime,
    required this.endTime,
    required this.recordingTypeId,
    required this.roomId,
    required this.hasDiscountCard,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'clientId': clientId,
        'sessionDate': sessionDate.toIso8601String(),
        'startTime': startTime,
        'endTime': endTime,
        'recordingTypeId': recordingTypeId,
        'roomId': roomId,
        'hasDiscountCard': hasDiscountCard ? 1 : 0,
        'price': price,
      };

  factory MusicSession.fromMap(Map<String, dynamic> map) {
    return MusicSession(
      id: map['id'].toString(),
      clientId: map['clientId'].toString(),
      sessionDate: DateTime.parse(map['sessionDate']),
      startTime: map['startTime'] as String,
      endTime: map['endTime'] as String,
      recordingTypeId: map['recordingTypeId'].toString(),
      roomId: map['roomId'].toString(),
      hasDiscountCard: map['hasDiscountCard'] == 1,
      price: (map['price'] as num).toDouble(),
    );
  }
}
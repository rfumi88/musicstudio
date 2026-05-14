import 'identity.dart';

class Client implements Identity {
  @override
  final String id;

  final String firstName;
  final String lastName;
  final String? middleName;

  final String phone;
  final String email;
  final String nickname;
  final String cardNumber;

  const Client({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.middleName,
    required this.phone,
    required this.email,
    required this.nickname,
    required this.cardNumber,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'firstName': firstName,
        'lastName': lastName,
        'middleName': middleName,
        'phone': phone,
        'email': email,
        'nickname': nickname,
        'cardNumber': cardNumber,
      };

  factory Client.fromMap(Map<String, dynamic> map) {
    return Client(
      id: map['id'].toString(),
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      middleName: map['middleName'] as String?,
      phone: map['phone'] as String,
      email: map['email'] as String,
      nickname: map['nickname'] as String,
      cardNumber: map['cardNumber'] as String,
    );
  }
}
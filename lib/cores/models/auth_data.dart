import 'package:hive/hive.dart';
import '../constants/hives/hive_type_ids.dart';

part 'auth_data.g.dart';

@HiveType(typeId: HiveTypeIds.auth)
class AuthData {
  @HiveField(0)
  int? userId;
  @HiveField(1)
  String? token;
  @HiveField(2)
  String? role;
  @HiveField(3)
  String? password;

  AuthData({
    this.userId,
    this.token,
    this.role,
    this.password,
  });

  AuthData.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    token = json['token'];
    role = json['role'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['token'] = token;
    data['role'] = role;
    data['password'] = password;
    return data;
  }
}

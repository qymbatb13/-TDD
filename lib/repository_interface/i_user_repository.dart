import 'package:flutter_application_1/entities/user.dart';

abstract class IUserRepository {
  Future<User?> getUser(int id);
}

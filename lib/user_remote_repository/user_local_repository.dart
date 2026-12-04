import 'package:flutter_application_1/entities/user.dart';
import 'package:flutter_application_1/repository_interface/i_user_repository.dart';

class LocalUserRepository implements IUserRepository {
  @override
  Future<User?> getUser(int id) async {
    return User(id: id);
  }
}

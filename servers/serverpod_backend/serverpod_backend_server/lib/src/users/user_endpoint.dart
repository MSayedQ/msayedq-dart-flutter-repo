import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class UserEndpoint extends Endpoint {
  Future<User> createUser(
    Session session,
    String name,
    String? email,
  ) async {
    final user = User(name: name, email: email);
    return User.db.insertRow(session, user);
  }

  Future<List<User>> getUsers(Session session) async {
    return User.db.find(session);
  }
}

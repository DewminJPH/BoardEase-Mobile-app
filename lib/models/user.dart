import 'package:boardzone/models/enums.dart';

class User {
  final int userId;
  String name;
  String email;
  String _password;
  Role role;
  bool _loggedIn = false;

  User({
     required this.userId,
    required this.name,
    required this.email,
    required String password,
    required this.role,
  }) : _password = password;

  bool login(String password){
    if(_password == password){
      _loggedIn = true;
      return true;
    }
    return false;
  }

  void logout()=> _loggedIn=false;

  void updateProfile({String? name, String? email, String? password}){
    if(name!=null) this.name=name;
    if(email!=null) this.email=email;
    if(password!=null) _password=password;
  }
  bool get isLoggedIn => _loggedIn;

  @override
  String toString() => 'User($userId) $name <$email> role:$role';

  
}